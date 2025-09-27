package vn.iotstar.repository;

import vn.iotstar.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Long> {
    
    // Hiển thị product có price từ thấp đến cao
    List<Product> findAllByOrderByPriceAsc();
    
    // Lấy tất cả product của 01 category
    List<Product> findByCategoryId(Long categoryId);
    
    // Lấy tất cả product của 01 category và sắp xếp theo giá
    List<Product> findByCategoryIdOrderByPriceAsc(Long categoryId);
    
    @Query("SELECT p FROM Product p WHERE p.category.id = :categoryId ORDER BY p.price ASC")
    List<Product> findProductsByCategoryIdOrderByPrice(Long categoryId);
}