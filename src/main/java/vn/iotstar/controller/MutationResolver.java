package vn.iotstar.controller;

import vn.iotstar.entity.Category;
import vn.iotstar.entity.Product;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.ProductRepository;
import vn.iotstar.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.graphql.data.method.annotation.Argument;
import org.springframework.graphql.data.method.annotation.MutationMapping;
import org.springframework.stereotype.Controller;

import java.math.BigDecimal;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class MutationResolver {
    
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    
    // User CRUD
    @MutationMapping
    public User createUser(@Argument String name, @Argument String email, @Argument String phone) {
        User user = User.builder()
                .name(name)
                .email(email)
                .phone(phone)
                .build();
        return userRepository.save(user);
    }
    
    @MutationMapping
    public User updateUser(@Argument Long id, @Argument String name, 
                          @Argument String email, @Argument String phone) {
        return userRepository.findById(id).map(user -> {
            if (name != null) user.setName(name);
            if (email != null) user.setEmail(email);
            if (phone != null) user.setPhone(phone);
            return userRepository.save(user);
        }).orElse(null);
    }
    
    @MutationMapping
    public Boolean deleteUser(@Argument Long id) {
        if (userRepository.existsById(id)) {
            userRepository.deleteById(id);
            return true;
        }
        return false;
    }
    
    // Product CRUD
    @MutationMapping
    public Product createProduct(@Argument String name, @Argument String description, 
                               @Argument BigDecimal price, @Argument Integer quantity, 
                               @Argument Long categoryId) {
        return categoryRepository.findById(categoryId).map(category -> {
            return productRepository.save(
                Product.builder()
                    .name(name)
                    .description(description)
                    .price(price)
                    .quantity(quantity)
                    .category(category)
                    .build()
            );
        }).orElse(null);
    }
    
    @MutationMapping
    public Product updateProduct(@Argument Long id, @Argument String name, 
                               @Argument String description, @Argument BigDecimal price, 
                               @Argument Integer quantity) {
        return productRepository.findById(id).map(product -> {
            if (name != null) product.setName(name);
            if (description != null) product.setDescription(description);
            if (price != null) product.setPrice(price);
            if (quantity != null) product.setQuantity(quantity);
            return productRepository.save(product);
        }).orElse(null);
    }
    
    @MutationMapping
    public Boolean deleteProduct(@Argument Long id) {
        if (productRepository.existsById(id)) {
            productRepository.deleteById(id);
            return true;
        }
        return false;
    }
    
    // Category CRUD
    @MutationMapping
    public Category createCategory(@Argument String name, @Argument String description) {
        return categoryRepository.save(
            Category.builder().name(name).description(description).build()
        );
    }
    
    @MutationMapping
    public Category updateCategory(@Argument Long id, @Argument String name, 
                                 @Argument String description) {
        return categoryRepository.findById(id).map(category -> {
            if (name != null) category.setName(name);
            if (description != null) category.setDescription(description);
            return categoryRepository.save(category);
        }).orElse(null);
    }
    
    @MutationMapping
    public Boolean deleteCategory(@Argument Long id) {
        if (categoryRepository.existsById(id)) {
            categoryRepository.deleteById(id);
            return true;
        }
        return false;
    }
}