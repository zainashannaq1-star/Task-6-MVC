Create Table Users
(
    UserID int Primary key identity(1,1),
    Email Nvarchar(50) unique,
    Password Nvarchar (50) Not Null,
    Name Nvarchar (50) Not Null,
    Role Nvarchar (50) Default 'User'
);

Create Table Products 
(
    ProductID int Primary Key Identity (1,1),
    Name Nvarchar (50) Not Null ,
    Description Nvarchar (100) Not Null ,
    ImageURL Nvarchar (500),
    CategoryID int,
    Foreign key (CategoryID) References Categories (CategoryID) 
);

Create Table Categories 
(
    CategoryID int Primary Key Identity (1,1),
    Name Nvarchar (50) Not Null ,
    Description Nvarchar (100) Not Null ,
    ImageURL Nvarchar (500) 
)

INSERT INTO Categories (Name, Description,  ImageURL) VALUES
('Electronics', 'Electronic devices and accessories', '/images/electronics.jpg'),
('Fashion', 'Clothing and fashion products', '/images/fashion.jpg'),
('Books', 'Educational and entertainment books', '/images/books.jpg');

INSERT INTO Users (Email, Password, Name, Role) VALUES
('admin@oyil.com', '123456', 'Admin User', 'Admin'),
('user@oyil.com', '123456', 'Normal User', 'User');

INSERT INTO Products (Name, Description, ImageURL, CategoryID) VALUES
('Laptop', 'Dell Core i7 Laptop', '/images/laptop.jpg', 1),
('T-Shirt', 'Black Cotton T-Shirt', '/images/tshirt.jpg', 2),
('C# Book', 'Learn ASP.NET MVC', '/images/csharp-book.jpg', 3);

SELECT * FROM Categories;


SELECT * FROM Products;




  