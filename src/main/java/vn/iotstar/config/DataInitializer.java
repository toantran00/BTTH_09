package vn.iotstar.config;

import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.Product;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.ProductRepository;
import vn.iotstar.repository.UserRepository;

import java.math.BigDecimal;

@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;

    @Override
    public void run(String... args) throws Exception {
        // Check if data already exists to prevent duplicate insertion
        if (userRepository.count() > 0) {
            System.out.println("Data already exists. Skipping initialization.");
            return;
        }

        // Create sample users only if they don't exist
        if (!userRepository.existsByEmail("nva@iotstar.vn")) {
            User user1 = User.builder()
                    .name("Nguyen Van A")
                    .email("nva@iotstar.vn")
                    .phone("0912345678")
                    .build();
            userRepository.save(user1);
        }
        
        if (!userRepository.existsByEmail("ttb@iotstar.vn")) {
            User user2 = User.builder()
                    .name("Tran Thi B")
                    .email("ttb@iotstar.vn")
                    .phone("0987654321")
                    .build();
            userRepository.save(user2);
        }

        // Create sample categories only if they don't exist
        Category category1 = null;
        Category category2 = null;
        
        if (categoryRepository.count() == 0) {
            category1 = Category.builder()
                    .name("Electronics")
                    .description("Electronic devices and gadgets")
                    .build();
            
            category2 = Category.builder()
                    .name("Books")
                    .description("Various books and publications")
                    .build();
            
            categoryRepository.save(category1);
            categoryRepository.save(category2);
        } else {
            // Get existing categories if they exist
            category1 = categoryRepository.findAll().get(0);
            category2 = categoryRepository.findAll().size() > 1 ? 
                       categoryRepository.findAll().get(1) : category1;
        }

        // Create sample products only if they don't exist
        if (productRepository.count() == 0) {
            Product product1 = Product.builder()
                    .name("Laptop Dell XPS 13")
                    .description("High-performance laptop for professionals")
                    .price(new BigDecimal("1299.99"))
                    .quantity(10)
                    .category(category1)
                    .build();
            
            Product product2 = Product.builder()
                    .name("iPhone 15 Pro")
                    .description("Latest smartphone from Apple")
                    .price(new BigDecimal("999.99"))
                    .quantity(25)
                    .category(category1)
                    .build();
            
            Product product3 = Product.builder()
                    .name("Spring Boot in Action")
                    .description("Comprehensive guide to Spring Boot")
                    .price(new BigDecimal("39.99"))
                    .quantity(100)
                    .category(category2)
                    .build();
            
            productRepository.save(product1);
            productRepository.save(product2);
            productRepository.save(product3);
        }

        System.out.println("Sample data initialized successfully!");
    }
}