<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GraphQL API Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .tab-content { padding: 20px 0; }
        .item-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; }
        .action-buttons { margin-top: 10px; }
        .loading { text-align: center; padding: 20px; }
    </style>
</head>
<body>
    <div class="container mt-4">
        <h1 class="text-center text-primary">GraphQL API Management</h1>
        <p class="text-center text-muted">Spring Boot 3 + GraphQL + SQL Server + JSP</p>
        
        <ul class="nav nav-tabs" id="myTab">
            <li class="nav-item"><a class="nav-link active" href="#products">Products</a></li>
            <li class="nav-item"><a class="nav-link" href="#users">Users</a></li>
            <li class="nav-item"><a class="nav-link" href="#categories">Categories</a></li>
        </ul>

        <div class="tab-content">
            <!-- Products Tab -->
            <div class="tab-pane fade show active" id="products">
                <div class="row">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header bg-primary text-white">
                                <h5>Add/Edit Product</h5>
                            </div>
                            <div class="card-body">
                                <form id="productForm">
                                    <input type="hidden" id="productId">
                                    <div class="mb-2">
                                        <input type="text" class="form-control form-control-sm" id="productName" placeholder="Product Name" required>
                                    </div>
                                    <div class="mb-2">
                                        <textarea class="form-control form-control-sm" id="productDescription" placeholder="Description" rows="2"></textarea>
                                    </div>
                                    <div class="mb-2">
                                        <input type="number" step="0.01" class="form-control form-control-sm" id="productPrice" placeholder="Price" required>
                                    </div>
                                    <div class="mb-2">
                                        <input type="number" class="form-control form-control-sm" id="productQuantity" placeholder="Quantity">
                                    </div>
                                    <div class="mb-2">
                                        <select class="form-control form-control-sm" id="productCategory" required>
                                            <option value="">Select Category</option>
                                        </select>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-sm w-100">Save Product</button>
                                    <button type="button" class="btn btn-secondary btn-sm w-100 mt-1" onclick="resetProductForm()">Reset</button>
                                </form>
                            </div>
                        </div>
                        <div class="card mt-3">
                            <div class="card-header bg-info text-white">
                                <h6>Filter by Category</h6>
                            </div>
                            <div class="card-body">
                                <select class="form-control form-control-sm" id="filterCategory" onchange="filterProductsByCategory()">
                                    <option value="">All Categories</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                                <h5>Product List (Price: Low to High)</h5>
                                <button class="btn btn-light btn-sm" onclick="loadProducts()">Refresh</button>
                            </div>
                            <div class="card-body">
                                <div id="productList"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Users Tab -->
            <div class="tab-pane fade" id="users">
                <div class="row">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header bg-primary text-white">
                                <h5>Add User</h5>
                            </div>
                            <div class="card-body">
                                <form id="userForm">
                                    <div class="mb-2">
                                        <input type="text" class="form-control form-control-sm" id="userName" placeholder="Full Name" required>
                                    </div>
                                    <div class="mb-2">
                                        <input type="email" class="form-control form-control-sm" id="userEmail" placeholder="Email" required>
                                    </div>
                                    <div class="mb-2">
                                        <input type="text" class="form-control form-control-sm" id="userPhone" placeholder="Phone">
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-sm w-100">Add User</button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header bg-success text-white">
                                <h5>User List</h5>
                            </div>
                            <div class="card-body">
                                <div id="userList"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Categories Tab -->
            <div class="tab-pane fade" id="categories">
                <div class="row">
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header bg-primary text-white">
                                <h5>Add Category</h5>
                            </div>
                            <div class="card-body">
                                <form id="categoryForm">
                                    <div class="mb-2">
                                        <input type="text" class="form-control form-control-sm" id="categoryName" placeholder="Category Name" required>
                                    </div>
                                    <div class="mb-2">
                                        <textarea class="form-control form-control-sm" id="categoryDescription" placeholder="Description" rows="2"></textarea>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-sm w-100">Add Category</button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-8">
                        <div class="card">
                            <div class="card-header bg-success text-white">
                                <h5>Category List</h5>
                            </div>
                            <div class="card-body">
                                <div id="categoryList"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        var GRAPHQL_URL = 'http://localhost:8092/graphql';

        // GraphQL utility function
        function graphqlQuery(query, variables) {
            variables = variables || {};
            return fetch(GRAPHQL_URL, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ query: query, variables: variables })
            })
            .then(function(response) {
                return response.json();
            })
            .then(function(result) {
                if (result.errors) {
                    console.error('GraphQL Errors:', result.errors);
                    alert('Error: ' + result.errors[0].message);
                }
                return result;
            })
            .catch(function(error) {
                console.error('GraphQL Error:', error);
                alert('Network error: ' + error.message);
                return null;
            });
        }

        // Escape HTML function
        function escapeHtml(text) {
            var div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }

        // Load categories for dropdowns
        function loadCategories() {
            var query = 'query { getAllCategories { id name } }';
            graphqlQuery(query).then(function(result) {
                if (result && result.data) {
                    var selects = ['productCategory', 'filterCategory'];
                    selects.forEach(function(selectId) {
                        var select = document.getElementById(selectId);
                        select.innerHTML = selectId === 'filterCategory' 
                            ? '<option value="">All Categories</option>'
                            : '<option value="">Select Category</option>';
                        result.data.getAllCategories.forEach(function(cat) {
                            select.innerHTML += '<option value="' + cat.id + '">' + cat.name + '</option>';
                        });
                    });
                }
            });
        }

        // Load products
        function loadProducts() {
            showLoading('productList');
            var query = 'query { getAllProducts { id name description price quantity category { id name } } }';
            graphqlQuery(query).then(function(result) {
                if (result && result.data) {
                    displayProducts(result.data.getAllProducts);
                }
            });
        }

        // Filter products by category
        function filterProductsByCategory() {
            var categoryId = document.getElementById('filterCategory').value;
            if (!categoryId) {
                loadProducts();
                return;
            }
            
            showLoading('productList');
            var query = 'query GetProductsByCategory($categoryId: ID!) { getProductsByCategory(categoryId: $categoryId) { id name description price quantity category { id name } } }';
            graphqlQuery(query, { categoryId: parseInt(categoryId) }).then(function(result) {
                if (result && result.data) {
                    displayProducts(result.data.getProductsByCategory);
                }
            });
        }

        // Display products
        function displayProducts(products) {
            var container = document.getElementById('productList');
            if (products.length === 0) {
                container.innerHTML = '<p class="text-muted">No products found.</p>';
                return;
            }

            var html = '';
            products.forEach(function(product) {
                html += '<div class="item-card">';
                html += '<h6>' + escapeHtml(product.name) + '</h6>';
                html += '<p class="mb-1 small">' + escapeHtml(product.description || 'No description') + '</p>';
                html += '<p class="mb-1 small"><strong>Price:</strong> $' + product.price + '</p>';
                html += '<p class="mb-1 small"><strong>Quantity:</strong> ' + (product.quantity || 0) + '</p>';
                html += '<p class="mb-2 small"><strong>Category:</strong> ' + ((product.category && product.category.name) || 'N/A') + '</p>';
                html += '<div class="action-buttons">';
                html += '<button class="btn btn-warning btn-sm me-1" onclick="editProduct(' + product.id + ')">Edit</button>';
                html += '<button class="btn btn-danger btn-sm" onclick="deleteProduct(' + product.id + ')">Delete</button>';
                html += '</div>';
                html += '</div>';
            });
            container.innerHTML = html;
        }

        // Product CRUD operations
        document.getElementById('productForm').addEventListener('submit', function(e) {
            e.preventDefault();
            var productId = document.getElementById('productId').value;
            
            if (productId) {
                // Update product
                var mutation = 'mutation UpdateProduct($id: ID!, $name: String, $description: String, $price: Float, $quantity: Int) { updateProduct(id: $id, name: $name, description: $description, price: $price, quantity: $quantity) { id name } }';
                graphqlQuery(mutation, {
                    id: parseInt(productId),
                    name: document.getElementById('productName').value,
                    description: document.getElementById('productDescription').value,
                    price: parseFloat(document.getElementById('productPrice').value),
                    quantity: parseInt(document.getElementById('productQuantity').value) || 0
                }).then(function() {
                    resetProductForm();
                    loadProducts();
                });
            } else {
                // Create product
                var mutation = 'mutation CreateProduct($name: String!, $description: String, $price: Float!, $quantity: Int, $categoryId: ID!) { createProduct(name: $name, description: $description, price: $price, quantity: $quantity, categoryId: $categoryId) { id name } }';
                graphqlQuery(mutation, {
                    name: document.getElementById('productName').value,
                    description: document.getElementById('productDescription').value,
                    price: parseFloat(document.getElementById('productPrice').value),
                    quantity: parseInt(document.getElementById('productQuantity').value) || 0,
                    categoryId: parseInt(document.getElementById('productCategory').value)
                }).then(function() {
                    resetProductForm();
                    loadProducts();
                });
            }
        });

        function editProduct(id) {
            var query = 'query { getProductById(id: ' + id + ') { id name description price quantity category { id } } }';
            graphqlQuery(query).then(function(result) {
                if (result && result.data && result.data.getProductById) {
                    var product = result.data.getProductById;
                    document.getElementById('productId').value = product.id;
                    document.getElementById('productName').value = product.name;
                    document.getElementById('productDescription').value = product.description || '';
                    document.getElementById('productPrice').value = product.price;
                    document.getElementById('productQuantity').value = product.quantity || 0;
                    document.getElementById('productCategory').value = (product.category && product.category.id) || '';
                }
            });
        }

        function deleteProduct(id) {
            if (confirm('Delete this product?')) {
                var mutation = 'mutation { deleteProduct(id: ' + id + ') }';
                graphqlQuery(mutation).then(function() {
                    loadProducts();
                });
            }
        }

        function resetProductForm() {
            document.getElementById('productForm').reset();
            document.getElementById('productId').value = '';
        }

        // User CRUD operations
        document.getElementById('userForm').addEventListener('submit', function(e) {
            e.preventDefault();
            var mutation = 'mutation CreateUser($name: String!, $email: String!, $phone: String) { createUser(name: $name, email: $email, phone: $phone) { id name } }';
            graphqlQuery(mutation, {
                name: document.getElementById('userName').value,
                email: document.getElementById('userEmail').value,
                phone: document.getElementById('userPhone').value
            }).then(function() {
                document.getElementById('userForm').reset();
                loadUsers();
            });
        });

        function loadUsers() {
            showLoading('userList');
            var query = 'query { getAllUsers { id name email phone createdAt } }';
            graphqlQuery(query).then(function(result) {
                if (result && result.data) {
                    var container = document.getElementById('userList');
                    var users = result.data.getAllUsers;
                    if (users.length === 0) {
                        container.innerHTML = '<p class="text-muted">No users found.</p>';
                    } else {
                        var html = '';
                        users.forEach(function(user) {
                            html += '<div class="item-card">';
                            html += '<h6>' + escapeHtml(user.name) + '</h6>';
                            html += '<p class="mb-1 small"><strong>Email:</strong> ' + escapeHtml(user.email) + '</p>';
                            html += '<p class="mb-1 small"><strong>Phone:</strong> ' + (user.phone || 'N/A') + '</p>';
                            html += '<p class="mb-2 small"><strong>Created:</strong> ' + new Date(user.createdAt).toLocaleString() + '</p>';
                            html += '<button class="btn btn-danger btn-sm" onclick="deleteUser(' + user.id + ')">Delete</button>';
                            html += '</div>';
                        });
                        container.innerHTML = html;
                    }
                }
            });
        }

        function deleteUser(id) {
            if (confirm('Delete this user?')) {
                var mutation = 'mutation { deleteUser(id: ' + id + ') }';
                graphqlQuery(mutation).then(function() {
                    loadUsers();
                });
            }
        }

        // Category CRUD operations
        document.getElementById('categoryForm').addEventListener('submit', function(e) {
            e.preventDefault();
            var mutation = 'mutation CreateCategory($name: String!, $description: String) { createCategory(name: $name, description: $description) { id name } }';
            graphqlQuery(mutation, {
                name: document.getElementById('categoryName').value,
                description: document.getElementById('categoryDescription').value
            }).then(function() {
                document.getElementById('categoryForm').reset();
                loadCategories();
                loadCategoriesList();
            });
        });

        function loadCategoriesList() {
            showLoading('categoryList');
            var query = 'query { getAllCategories { id name description } }';
            graphqlQuery(query).then(function(result) {
                if (result && result.data) {
                    var container = document.getElementById('categoryList');
                    var categories = result.data.getAllCategories;
                    if (categories.length === 0) {
                        container.innerHTML = '<p class="text-muted">No categories found.</p>';
                    } else {
                        var html = '';
                        categories.forEach(function(cat) {
                            html += '<div class="item-card">';
                            html += '<h6>' + escapeHtml(cat.name) + '</h6>';
                            html += '<p class="mb-2 small">' + escapeHtml(cat.description || 'No description') + '</p>';
                            html += '<button class="btn btn-danger btn-sm" onclick="deleteCategory(' + cat.id + ')">Delete</button>';
                            html += '</div>';
                        });
                        container.innerHTML = html;
                    }
                }
            });
        }

        function deleteCategory(id) {
            if (confirm('Delete this category?')) {
                var mutation = 'mutation { deleteCategory(id: ' + id + ') }';
                graphqlQuery(mutation).then(function() {
                    loadCategories();
                    loadCategoriesList();
                });
            }
        }

        // Utility functions
        function showLoading(elementId) {
            document.getElementById(elementId).innerHTML = '<div class="loading"><div class="spinner-border spinner-border-sm" role="status"><span class="visually-hidden">Loading...</span></div><span>Loading...</span></div>';
        }

        // Tab switching
        document.querySelectorAll('#myTab a').forEach(function(tab) {
            tab.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Remove active class from all tabs and content
                document.querySelectorAll('#myTab .nav-link').forEach(function(link) {
                    link.classList.remove('active');
                });
                document.querySelectorAll('.tab-pane').forEach(function(pane) {
                    pane.classList.remove('show', 'active');
                });
                
                // Add active class to clicked tab
                this.classList.add('active');
                
                // Show corresponding content
                var targetId = this.getAttribute('href');
                var targetPane = document.querySelector(targetId);
                if (targetPane) {
                    targetPane.classList.add('show', 'active');
                    
                    // Load data based on tab
                    if (targetId === '#products') {
                        loadProducts();
                    } else if (targetId === '#users') {
                        loadUsers();
                    } else if (targetId === '#categories') {
                        loadCategoriesList();
                    }
                }
            });
        });

        // Initialize when page loads
        document.addEventListener('DOMContentLoaded', function() {
            loadCategories();
            loadProducts();
        });
    </script>
</body>
</html>