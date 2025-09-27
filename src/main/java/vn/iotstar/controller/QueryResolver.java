package vn.iotstar.controller;

import vn.iotstar.entity.Category;
import vn.iotstar.entity.Product;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.ProductRepository;
import vn.iotstar.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.graphql.data.method.annotation.Argument;
import org.springframework.graphql.data.method.annotation.QueryMapping;
import org.springframework.stereotype.Controller;

import java.util.List;
import java.util.Optional;

@Controller
@RequiredArgsConstructor
public class QueryResolver {
    
    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    
    // User Queries
    @QueryMapping
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    
    @QueryMapping
    public Optional<User> getUserById(@Argument Long id) {
        return userRepository.findById(id);
    }
    
    // Product Queries - Hiển thị từ thấp đến cao
    @QueryMapping
    public List<Product> getAllProducts() {
        return productRepository.findAllByOrderByPriceAsc();
    }
    
    // Lấy product theo category
    @QueryMapping
    public List<Product> getProductsByCategory(@Argument Long categoryId) {
        return productRepository.findByCategoryIdOrderByPriceAsc(categoryId);
    }
    
    @QueryMapping
    public Optional<Product> getProductById(@Argument Long id) {
        return productRepository.findById(id);
    }
    
    // Category Queries
    @QueryMapping
    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }
    
    @QueryMapping
    public Optional<Category> getCategoryById(@Argument Long id) {
        return categoryRepository.findById(id);
    }
}