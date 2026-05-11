create database bookstore;
use bookstore;
CREATE TABLE Categories (Category_id VARCHAR(20) NOT NULL PRIMARY KEY, Name VARCHAR(100), Description TEXT);

CREATE TABLE Publishers (Publisher_id INT NOT NULL PRIMARY KEY, Name VARCHAR(100), Address TEXT, Contact_email VARCHAR(100));

CREATE TABLE Payment_methods (Payment_method_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, Name VARCHAR(100), Description TEXT);

CREATE TABLE Shipping_methods (Shipping_method_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, Name VARCHAR(100), Cost INT, Description TEXT);

CREATE TABLE Users (User_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, Username VARCHAR(100) NOT NULL, Email VARCHAR(255) NOT NULL, Password VARCHAR(255) NOT NULL, Full_name VARCHAR(255) NOT NULL, Address TEXT, Phone_number VARCHAR(20), Registration_date DATE);

CREATE TABLE Authors (Author_id INT NOT NULL PRIMARY KEY, Name VARCHAR(100), Bio TEXT, Website VARCHAR(255), Country VARCHAR(50));

CREATE TABLE Books (ISBN INT NOT NULL PRIMARY KEY, Title VARCHAR(255), Author_id INT, Publisher_id INT, Category_id VARCHAR(20), Description TEXT, Price DECIMAL(10,2), Stock INT, Published_date DATE, Language VARCHAR(50), FOREIGN KEY (Author_id) REFERENCES authors(Author_id), FOREIGN KEY (Publisher_id) REFERENCES publishers(Publisher_id), FOREIGN KEY (Category_id) REFERENCES categories(Category_id));

CREATE TABLE Cart (Cart_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, User_id INT, ISBN INT, Quantity INT, FOREIGN KEY (User_id) REFERENCES users(User_id), FOREIGN KEY (ISBN) REFERENCES books(ISBN));

CREATE TABLE Review (Review_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, ISBN INT, User_id INT, Num_of_star_ratings INT, Comment TEXT, FOREIGN KEY (ISBN) REFERENCES books(ISBN), FOREIGN KEY (User_id) REFERENCES users(User_id));

CREATE TABLE Orders (Order_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, User_id INT, ISBN INT, Payment_method_id INT, Shipping_method_id INT, Order_date DATE, Quantity INT, Total_amount INT, FOREIGN KEY (User_id) REFERENCES users(User_id), FOREIGN KEY (ISBN) REFERENCES books(ISBN), FOREIGN KEY (Payment_method_id) REFERENCES payment_methods(Payment_method_id), FOREIGN KEY (Shipping_method_id) REFERENCES shipping_methods(Shipping_method_id));



INSERT INTO Authors VALUES (10000, 'Harper Lee', 'Harper Lee was an American novelist best known for her 1960 Pulitzer Prize-winning novel "To Kill a Mockingbird."', NULL, 'United States'), (10001, 'J.K. Rowling', 'J.K. Rowling is a British author best known for creating the Harry Potter fantasy series.', 'jkrowling.com', 'United Kingdom'), (10002, 'Jane Austen', 'Jane Austen was an English novelist known for her six major novels depicting the British landed gentry.', NULL, 'United Kingdom'), (10003, 'F. Scott Fitzgerald', 'F. Scott Fitzgerald was an American novelist known for his portrayal of the Jazz Age in "The Great Gatsby."', NULL, 'United States'), (10004, 'George Orwell', 'George Orwell was an English novelist and essayist known for his works "Animal Farm" and "1984."', NULL, 'United Kingdom'), (10005, 'J.D. Salinger', 'J.D. Salinger was an American author best known for his novel "The Catcher in the Rye."', NULL, 'United States'), (10006, 'William Golding', 'William Golding was a British novelist best known for his novel "Lord of the Flies."', NULL, 'United Kingdom'), (10007, 'M.T. Vasudevan Nair', 'M.T. Vasudevan Nair is an Indian author and filmmaker known for his contributions to Malayalam literature.', NULL, 'India'), (10008, 'O.V. Vijayan', 'O.V. Vijayan was an Indian author and cartoonist known for his novel "Khasakkinte Ithihasam."', NULL, 'India'), (10009, 'S.K. Pottekkatt', 'S.K. Pottekkatt was an Indian writer known for his contributions to Malayalam literature.', NULL, 'India'), (10010, 'C. Radhakrishnan', 'C. Radhakrishnan is an Indian author known for his novels and short stories in Malayalam.', NULL, 'India'), (10011, 'Vaikom Muhammad Basheer', 'Vaikom Muhammad Basheer was a Malayalam fiction writer known for his humanistic approach to literature.', NULL, 'India'), (10012, 'Benyamin', 'Benyamin is an Indian author known for his novel "Aatujeevitham" which won the Kerala Sahitya Akademi Award.', NULL, 'India'), (10013, 'Harivansh Rai Bachchan', 'Harivansh Rai Bachchan was an Indian poet known for his Hindi poems, including "Madhushala."', NULL, 'India'), (10014, 'Munshi Premchand', 'Munshi Premchand was an Indian writer famous for his modern Hindustani literature.', NULL, 'India'), (10015, 'Shrilal Shukla', 'Shrilal Shukla was an Indian author known for his satirical novel "Raag Darbari."', NULL, 'India'), (10016, 'Shivaji Sawant', 'Shivaji Sawant was an Indian author known for his novel "Mrityunjay," based on the life of Karna.', NULL, 'India'), (10017, 'Paulo Coelho', 'Paulo Coelho is a Brazilian author known for his philosophical novel "The Alchemist."', 'paulocoelhoblog.com', 'Brazil'), (10018, 'Oscar Wilde', 'Oscar Wilde was an Irish poet and playwright known for his novel "The Picture of Dorian Gray."', NULL, 'Ireland'), (10019, 'Aldous Huxley', 'Aldous Huxley was an English writer known for his dystopian novel "Brave New World."', NULL, 'United Kingdom'), (10020, 'Fyodor Dostoevsky', 'Fyodor Dostoevsky was a Russian novelist known for his psychological novel "Crime and Punishment."', NULL, 'Russia'), (10021, 'Khaled Hosseini', 'Khaled Hosseini is an Afghan-American author known for his novel "The Kite Runner."', 'khaledhosseini.com', 'Afghanistan'), (10022, 'Delia Owens', 'Delia Owens is an American author known for her novel "Where the Crawdads Sing."', 'deliaowens.com', 'United States'), (10023, 'Donna Tartt', 'Donna Tartt is an American author known for her novels "The Secret History" and "The Goldfinch."', NULL, 'United States'), (10024, 'Tara Westover', 'Tara Westover is an American author known for her memoir "Educated."', 'tarawestover.com', 'United States'), (10025, 'Andy Weir', 'Andy Weir is an American author known for his science fiction novel "The Martian."', 'andyweirauthor.com', 'United States'), (10026, 'Madeline Miller', 'Madeline Miller is an American author known for her novel "Circe."', 'madelinemiller.com', 'United States'), (10027, 'Kristin Hannah', 'Kristin Hannah is an American author known for her novel "The Nightingale."', 'kristinhannah.com', 'United States'), (10028, 'Erin Morgenstern', 'Erin Morgenstern is an American author best known for her novel "The Night Circus," which intricately weaves together magic, mystery, and romance.', 'erinmorgenstern.com', 'United States'), (10029, 'Patrick Rothfuss', 'Patrick Rothfuss is an American writer acclaimed for his fantasy series "The Kingkiller Chronicle," known for its rich world-building and compelling storytelling.', 'patricks-rothfuss.com', 'United States'), (10030, 'Kurt Vonnegut', 'Kurt Vonnegut was an influential American writer known for his satirical and humanist novels, such as "Slaughterhouse-Five" .', NULL, 'United States'), (10031, 'Gail Honeyman', 'Gail Honeyman is a Scottish author celebrated for her debut novel "Eleanor Oliphant Is Completely Fine,"', NULL, 'Scotland');

SELECT * FROM Authors;


INSERT INTO Categories VALUES ('a', 'Fiction', 'Books that feature fictional narratives.'), ('b', 'Fantasy', 'Books that involve magical or fantastical elements.'), ('c', 'Romance', 'Books that focus on romantic relationships.'), ('d', 'Classics', 'Books that are widely considered as classics of literature.'), ('e', 'Dystopian', 'Books that depict oppressive and controlled societies.'), ('f', 'Allegory', 'Books that use symbolic characters or events to convey deeper meaning.'), ('g', 'Mythological', 'Books that retell or explore myths and legends.'), ('h', 'Historical Fiction', 'Books set in the past, often incorporating real historical events or figures.'), ('i', 'Psychological Fiction', 'Books that delve into the complexities of the human mind and emotions.'), ('j', 'Mythology', 'Books that explore the myths and legends of various cultures.'), ('k', 'Mystery', 'Books that involve solving a crime or unraveling a puzzle.'), ('l', 'Contemporary Fiction', 'Books that reflect modern life and society.'), ('m', 'Memoir', 'Books that recount personal experiences and memories.');

SELECT * FROM Categories;


INSERT INTO Publishers VALUES (101, 'HarperCollins', '195 Broadway, New York, NY 10007, United States','contact@harpercollins.com'), (102, 'Bloomsbury Publishing', '50 Bedford Square, London, WC1B 3DP, United Kingdom', 'contact@bloomsbury.com'), (103, 'Penguin Classics', '80 Strand, London, WC2R 0RL, United Kingdom','contact@penguin.co.uk'), (104, 'Scribner', '1230 Avenue of the Americas, New York, NY 10020, United States', 'contact@scribner.com'), (105, 'Houghton Mifflin Harcourt', '125 High Street, Boston, MA 02110, United States','contact@hmhco.com'), (106, 'Little, Brown and Company', '1290 Avenue of the Americas, New York, NY 10104, United States', 'contact@littlebrown.com'), (107, 'Faber and Faber', 'Bloomsbury House, 74-77 Great Russell Street, London, WC1B 3DA, United Kingdom', 'contact@faber.co.uk'), (108, 'Random House', '1745 Broadway, New York, NY 10019, United States',  'contact@randomhouse.com'), (109, 'DC Books', 'DC Kizhakemuri Edam, Good Shepherd Street, Kottayam, Kerala 686001, India',  'contact@dcbooks.com'), (110, 'Sahitya Akademi', 'Rabindra Bhavan, 35 Ferozeshah Road, New Delhi - 110001, India',  'contact@sahitya-akademi.gov.in'), (111, 'Jnanpith Publications', 'Jnanpith Publications, 18/1 Vijay Nagar, Delhi, India',  'contact@jnanpith.net'), (112, 'Penguin India', '11 Community Centre, Panchsheel Park, New Delhi - 110017, India',  'contact@penguinindia.com'), (113, 'Rupa Publications', '7/16, Ansari Road, Daryaganj, New Delhi - 110002, India',  'contact@rupapublications.com'), (114, 'Roli Books', 'M-75, Greater Kailash II Market, New Delhi - 110048, India',  'contact@rolibooks.com'), (115, 'Aleph Book Company', '5th Floor, 10, Community Centre, Zamrudpur, New Delhi - 110048, India','contact@alephbookcompany.com'), (116, 'Penguin Random House India', '7th Floor, Infinity Tower C, DLF Cyber City, Gurgaon - 122002, Haryana, India', 'contact@penguinrandomhouse.in'), (117, 'HarperCollins India', 'A-75, Sector 57, Noida - 201301, Uttar Pradesh, India', 'contact@harpercollins.co.in'), (118, 'Westland Publications', '61, 2nd Floor, Silver Jubilee Park Road, Bangalore - 560001, Karnataka, India','contact@westlandbooks.in');
SELECT * FROM Publishers;


INSERT INTO Books VALUES (1, 'To Kill a Mockingbird', 10000, 101, 'd', 'A classic novel set in the American South.', 10.99, 50, '1960-07-11', 'English'), (2, 'Harry Potter and the Philosopher''s...', 10001, 102, 'b', 'The first book in the Harry Potter series.', 12.99, 30, '1997-06-26', 'English'), (3, 'Pride and Prejudice', 10002, 102, 'c', 'A timeless romance novel set in 19th-century England.', 9.99, 40, '1813-01-28', 'English'), (4, 'The Great Gatsby', 10003, 104, 'd', 'A tale of love, greed, and the American Dream.', 11.5, 35, '1925-04-10', 'English'), (5, '1984', 10004, 103, 'e', 'A dystopian novel exploring themes of totalitarianism.', 8.95, 25, '1949-06-08', 'English'), (6, 'The Catcher in the Rye', 10005, 106, 'l', 'A coming-of-age novel that has become a classic.', 9.75, 45, '1951-07-16', 'English'), (7, 'Animal Farm', 10006, 104, 'f', 'A political allegory reflecting events leading up to the Russian Revolution.', 7.99, 55, '1945-08-17', 'English'), (8, 'The Hobbit', 10007, 105, 'b', 'A fantasy novel set in Tolkien''s Middle-earth.', 10.25, 60, '1937-09-21', 'English'), (9, 'Lord of the Flies', 10008, 107, 'l', 'A novel about a group of boys stranded on an island.', 8.75, 40, '1954-09-17', 'English'), (10, 'Randaamoozham', 10009, 109, 'j', 'This novel retells the Indian epic Mahabharata from the perspective of Bhima, offering a fresh and insightful narrative.', 15.5, 20, '1984-01-01', 'Malayalam');

INSERT INTO Books VALUES (11, 'Naalukettukal', 10010, 110, 'l', 'This novel intricately explores the lives and relationships of four brothers against the backdrop of Kerala''s socio-cultural milieu.', 14.99, 25, '1958-01-01', 'Malayalam'), (12, 'Khasakkinte Ithihasam', 10011, 109, 'l', 'Set in the fictional village of Khasak, this novel delves into the existential journey of its protagonist, Ravi, as he navigates through life''s complexities.', 12.75, 30, '1969-01-01', 'Malayalam'), (13, 'Oru Dathu Katha', 10012, 109, 'l', 'This collection of short stories portrays the human condition through vivid and evocative narratives, reflecting the diverse experiences of life.', 11.25, 35, '1945-01-01', 'Malayalam'), (14, 'Rajarajavilasam', 10013, 114, 'h', 'Through the lens of historical fiction, this novel provides a compelling glimpse into the royal court of Travancore, depicting the intrigues, alliances, and power struggles of the era.', 13.99, 28, '1980-01-01', 'Malayalam'), (15, 'Pathiraakkari', 10014, 113, 'l', 'This novella narrates the whimsical yet endearing tale of Pathumma, a young woman known for her eccentricities and unconventional approach to life.', 10.99, 42, '1975-01-01', 'Malayalam'), (16, 'Aatujeevitham', 10015, 109, 'm', 'This poignant novel follows the journey of Najeeb, an Indian migrant worker in the Middle East, as he grapples with the harsh realities of labor exploitation and yearns for freedom and redemption.', 14.5, 30, '2008-01-01', 'Malayalam'), (17, 'Madhushala', 10016, 109, 'm', 'A collection of Hindi poems exploring themes of life, death, and the pursuit of meaning.', 13.5, 20, '1935-01-01', 'Hindi'), (18, 'Gaban', 10017, 113, 'm', 'A novel that delves into the themes of greed, social hypocrisy, and moral decay in pre-independence India.', 11.99, 25, '1931-01-01', 'Hindi'), (19, 'Nirmala', 10018, 113, 'm', 'A classic novel that portrays the struggles of a young woman named Nirmala, who faces societal pressure and personal challenges in her quest for love and dignity.', 12.25, 30, '1927-01-01', 'Hindi'), (20, 'Raag Darbari', 10019, 114, 'l', 'A satirical novel that offers a humorous yet incisive critique of Indian society, politics, and bureaucracy, through the experiences of its protagonist, Ranganath.', 14.75, 35, '1968-01-01', 'Hindi');

INSERT INTO Books VALUES (21, 'Godan', 10020, 114, 'l', 'A masterpiece of Hindi literature, this novel tells the story of a poor peasant named Hori who dreams of owning a cow, symbolizing his aspirations for a better life.', 10.99, 40, '1936-01-01', 'Hindi'), (22, 'Mrityunjay', 10021, 114, 'h', 'A historical novel based on the life of Karna, one of the central characters of the Indian epic Mahabharata, exploring themes of fate, destiny, and human nature.', 15.99, 28, '1979-01-01', 'Hindi'), (23, 'Mansarovar', 10022, 114, 'm', 'A collection of short stories that depict the struggles, aspirations, and dilemmas of ordinary people, offering a vivid portrayal of Indian society in the early 20th century.', 11.75, 33, '1936-01-01', 'Hindi'), (24, 'The Alchemist', 10023, 101, 'f', 'A philosophical novel that follows the journey of Santiago, a shepherd boy, as he embarks on a quest for treasure and self-discovery.', 9.5, 45, '1988-01-01', 'English'), (25, 'The Lord of the Rings', 10024, 105, 'b', 'A epic fantasy series set in the fictional world of Middle-earth, following the quest to destroy the One Ring and defeat the Dark Lord Sauron.', 18.99, 20, '1954-07-29', 'English'), (26, 'Slaughterhouse-Five', 10025, 105, 'l', 'A satirical novel that explores the experiences of a soldier named Billy Pilgrim during World War II and his encounters with extraterrestrial beings.', 11.25, 38, '1969-03-31', 'English'), (27, 'The Picture of Dorian Gray', 10026, 103, 'f', 'A philosophical novel that examines the nature of beauty, morality, and the consequences of aestheticism, through the story of a young man who remains youthful while his portrait ages.', 10.75, 27, '1890-07-01', 'English'), (28, 'Brave New World', 10027, 101, 'e', 'A dystopian novel that portrays a futuristic society where people are genetically engineered and controlled through psychological conditioning.', 12.25, 32, '1932-01-01', 'English'), (29, 'Crime and Punishment', 10028, 101, 'i', 'A psychological novel that follows the mental anguish and moral dilemmas of Raskolnikov, a young ex-student who commits a murder and grapples with its consequences.', 13.99, 23, '1866-01-01', 'English'), (30, 'The Kite Runner', 10029, 102, 'l', 'A novel that explores themes of friendship, betrayal, and redemption, as a young boy named Amir confronts his past and seeks atonement for his sins.', 14.5, 29, '2003-05-29', 'English');

INSERT INTO Books VALUES (31, 'The Night Circus', 10030, 105, 'f', 'A mesmerizing tale of a magical competition between two young illusionists, set within a mysterious circus that only appears at night.', 12.99, 35, '2011-09-13', 'English'), (32, 'The Secret History', 10023, 103, 'l', 'A dark and atmospheric novel that follows a group of elite students studying Greek at a small college, where secrets and tragedies unravel with deadly consequences.', 14.5, 28, '1992-09-05', 'English'), (33, 'The Name of the Wind', 10029, 102, 'b', 'The first book in the Kingkiller Chronicle series, chronicling the life of a gifted young magician named Kvothe as he navigates the trials and tribulations of a fantastical world.', 13.25, 31, '2007-03-27', 'English'), (34, 'The Nightingale', 10027, 102, 'h', 'Set during World War II, this novel tells the story of two sisters in Nazi-occupied France who embark on separate paths of resistance and survival.', 11.99, 25, '2015-02-03', 'English'), (35, 'The Martian', 10025, 102, 'a', 'A gripping tale of survival and ingenuity, as an astronaut stranded on Mars fights to stay alive and find a way back to Earth.', 10.75, 37, '2011-02-11', 'English'), (36, 'Circe', 10026, 102, 'g', 'A reimagining of the story of Circe, the enchantress from Homer''s Odyssey, exploring her journey from exile to power as she discovers her own strength and identity.', 13.75, 33, '2018-04-10', 'English'), (37, 'The Goldfinch', 10023, 102, 'l', 'Winner of the Pulitzer Prize, this novel follows the life of a young boy named Theo Decker after he survives a tragic accident and becomes entangled in the world of art forgery.', 14.99, 29, '2013-10-22', 'English'), (38, 'Eleanor Oliphant Is Completely Fine', 10031, 102, 'l', 'A heartwarming and poignant story of a socially awkward woman named Eleanor Oliphant who embarks on a journey of self-discovery and friendship.', 12.25, 36, '2017-09-05', 'English'), (39, 'Educated', 10024, 102, 'm', 'An inspiring memoir that recounts the author''s journey from growing up in a strict, isolated household to pursuing education against all odds, ultimately finding her own path.', 11.5, 24, '2018-02-20', 'English'), (40, 'Where the Crawdads Sing', 10031, 102, 'm', 'A mesmerizing mystery set in the marshes of North Carolina, where a young girl named Kya Clark becomes entangled in a murder investigation while living a solitary life in nature.', 13.99, 30, '2018-08-14', 'English');

SELECT * FROM Books;



INSERT INTO shipping_methods VALUES (11, 'Standard', 5, 'Regular shipping method'),(22, 'Express', 10, 'Expedited shipping method'),(33, 'Free Shipping', 0, 'Free shipping for orders above a certain amount');

SELECT * FROM Shipping_methods;



INSERT INTO payment_methods VALUES (10, 'Credit Card', 'Pay with a credit or debit card'),(20, 'PayPal', 'Pay with PayPal'),(30, 'Bank Transfer', 'Transfer money directly from bank account');


SELECT * FROM payment_methods;











DELIMITER //

CREATE PROCEDURE Review_the_Book(
    IN p_order_id INT,
    IN p_num_of_star_ratings INT,
    IN p_comment TEXT
)
BEGIN
    DECLARE v_isbn INT;
    DECLARE v_user_id INT;

    -- Get ISBN and user_id from the order_id
    SELECT ISBN, User_id INTO v_isbn, v_user_id
    FROM Orders
    WHERE Order_id = p_order_id;

    -- Insert into Review table
    INSERT INTO Review (ISBN, User_id, Num_of_star_ratings, Comment)
    VALUES (v_isbn, v_user_id, p_num_of_star_ratings, p_comment);

    -- Display all contents of the Review table
    SELECT * FROM Review;
END //

DELIMITER ;

CALL Review_the_Book(5, 4, 'This book was excellent!');




DELIMITER //

CREATE PROCEDURE Add_to_Cart(
    IN p_user_id INT,
    IN p_book_title VARCHAR(255)
)
BEGIN
    DECLARE v_isbn INT;
    DECLARE v_quantity INT;

    -- Get ISBN and quantity from the book title
    SELECT ISBN, Stock INTO v_isbn, v_quantity
    FROM Books
    WHERE Title = p_book_title;

    IF v_quantity > 0 THEN
        -- Insert into Cart table
        INSERT INTO Cart (User_id, ISBN, Quantity)
        VALUES (p_user_id, v_isbn, 1); -- Assuming adding only one book to the cart

        -- Display all cart details with the entered user_id and ISBN
        SELECT * FROM Cart WHERE User_id = p_user_id AND ISBN = v_isbn;
    ELSE
        SELECT 'The book is out of stock.' AS Message;
    END IF;
END //

DELIMITER ;

 CALL Add_to_Cart(10, 'The Alchemist');






DELIMITER //

CREATE PROCEDURE InsertUser(
    IN p_Username VARCHAR(255),
    IN p_Email VARCHAR(255),
    IN p_Password VARCHAR(255),
    IN p_Full_name VARCHAR(255),
    IN p_Address VARCHAR(255),
    IN p_Phone_number VARCHAR(20),
    IN p_Registration_date DATE
)
BEGIN
    -- Insert user into Users table
    INSERT INTO Users (Username, Email, Password, Full_name, Address, Phone_number, Registration_date)
    VALUES (p_Username, p_Email, p_Password, p_Full_name, p_Address, p_Phone_number, p_Registration_date);

    -- Display details of the inserted user
    SELECT * FROM Users WHERE Username = p_Username AND Email = p_Email;
END //

DELIMITER ;

CALL InsertUser('annie', 'annie@gmail.com', 'password123', 'Annie T G', 'Neyyatinkara', '123-456-7890', '2023-09-15');
CALL InsertUser('krishna', 'krish@gmail.com', 'krish123', 'Krishna S S', 'Vettamukku', '144-211-7866', '2024-08-11');
CALL InsertUser( 'midhu','midhu@gmail.com','midhu13','Midhu Raj','Alapuzha','578-1204','2024-04-13');



DELIMITER //

CREATE PROCEDURE PlaceOrder(
    IN p_book_name VARCHAR(255),
    IN p_quantity INT,
    IN p_shipping_method_name VARCHAR(100),
    IN p_payment_method_name VARCHAR(100),
    IN p_user_id INT
)
BEGIN
    DECLARE v_isbn INT;
    DECLARE v_shipping_method_id INT;
    DECLARE v_payment_method_id INT;
    DECLARE v_shipping_cost DECIMAL(10, 2);
    DECLARE v_book_price DECIMAL(10, 2);
    DECLARE book_total_amount DECIMAL(10, 2);
    DECLARE book_title VARCHAR(255);

    -- Find ISBN and Title of the book
    SELECT ISBN, Title INTO v_isbn, book_title
    FROM Books
    WHERE Title = p_book_name;

    -- Find Shipping Method ID and Shipping Cost
    SELECT Shipping_method_id, Cost INTO v_shipping_method_id, v_shipping_cost
    FROM Shipping_methods
    WHERE Name = p_shipping_method_name;

    -- Find Payment Method ID
    SELECT Payment_method_id INTO v_payment_method_id
    FROM Payment_methods
    WHERE Name = p_payment_method_name;

    -- Find Price of the Book
    SELECT Price INTO v_book_price
    FROM Books
    WHERE ISBN = v_isbn;

    -- Calculate Total Amount
    SET book_total_amount = (v_book_price * p_quantity) + v_shipping_cost;

    -- Insert into Orders table
    INSERT INTO Orders (User_id, ISBN, Order_date, Quantity, Total_amount, Payment_method_id, Shipping_method_id)
    VALUES (p_user_id, v_isbn, CURDATE(), p_quantity, book_total_amount, v_payment_method_id, v_shipping_method_id);

    -- Decrease stock of the ordered book
    UPDATE Books
    SET Stock = Stock - p_quantity
    WHERE ISBN = v_isbn;

   -- Display the total amount and book title
   SELECT book_title, book_total_amount;
END //

DELIMITER ;

CALL PlaceOrder('The Hobbit', 2, 'Standard', 'Credit Card', 8);
CALL PlaceOrder('Godan', 5, 'Free Shipping', 'Bank Transfer', 9);


DELIMITER //
DROP PROCEDURE IF EXISTS Select_Book_By_Title//
CREATE PROCEDURE Select_Book_By_Title(
    IN p_book_title VARCHAR(255)
)
BEGIN
    SELECT ISBN, Title, Price, Stock
    FROM books
    WHERE LOWER(Title) LIKE  CONCAT('%', LOWER(p_book_title), '%');
END //
DELIMITER ;

CALL Select_Book_By_Title('
The');
