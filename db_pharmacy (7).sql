-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 11, 2026 at 01:34 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pharmacy`
--

-- --------------------------------------------------------

--
-- Table structure for table `ep_cart`
--

CREATE TABLE `ep_cart` (
  `cart_id` int(11) NOT NULL,
  `u_id` int(11) DEFAULT NULL,
  `p_id` int(11) NOT NULL,
  `pname` varchar(50) NOT NULL,
  `qty` int(20) NOT NULL,
  `price` int(20) NOT NULL,
  `guest_id` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_cart`
--

INSERT INTO `ep_cart` (`cart_id`, `u_id`, `p_id`, `pname`, `qty`, `price`, `guest_id`) VALUES
(61, 12, 24, 'Amoxicillin 500 mg', 1, 85, '0'),
(62, 28, 25, 'Cetirizine 10 mg', 1, 40, '0'),
(63, 28, 24, 'Amoxicillin 500 mg', 1, 85, '0'),
(90, 33, 29, 'Ibuprofen 400 mg', 1, 55, NULL),
(91, 34, 29, 'Ibuprofen 400 mg', 1, 55, NULL),
(92, 26, 29, 'Ibuprofen 400 mg', 1, 55, NULL),
(93, 26, 25, 'Cetirizine 10 mg', 1, 40, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ep_category`
--

CREATE TABLE `ep_category` (
  `c_id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `cat_image` varchar(1000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_category`
--

INSERT INTO `ep_category` (`c_id`, `category_name`, `description`, `cat_image`) VALUES
(1, 'Diabetes care', 'Diabetes care is the comprehensive,, lifelong management of chronic high blood sugar through lifestyle modifications, blood glucose monitoring, medication (such as insulin or oral agents), and risk reduction for complications. It involves a team approach—including doctors and patients—to maintain target glucose levels, manage weight, and prevent damage to eyes, kidneys, and nerves. ', 'category_1770375861.png'),
(2, 'stomach care', 'Stomach care involves maintaining a healthy digestive system through a balanced, high-fiber diet, proper hydration, and stress management. Essential habits include eating smaller, frequent meals to aid digestion, limiting alcohol, quitting tobacco, and using NSAIDs cautiously to prevent irritation. Regular exercise, probiotics, and yoga can also promote gut health. ', 'category_1770376037.png'),
(3, 'Vitamins', 'Vitamins are essential organic compounds your body needs in small amounts to grow, develop, and function properly, acting as vital helpers in metabolic processes, immunity, and cell maintenance, but generally can\'t be made by the body, requiring intake through diet or supplements. They\'re classified as either fat-soluble (A, D, E, K, stored in the body) or water-soluble (C and the B vitamins, flushed out in urine).  ', 'category_1770376549.png'),
(4, 'Hair care', 'Hair care is the comprehensive practice of hygiene, maintenance, and styling to ensure healthy, clean, and strong hair. It involves a tailored routine of cleansing, conditioning, and protecting hair from damage caused by environment or styling, essential for scalp health, hair growth, and overall aesthetic confidence. ', 'category_1770376146.png'),
(5, 'Woman care', 'WomanCare\" typically refers to specialized healthcare services, organizations, or products focused on women\'s reproductive and general health, with major entities including DKT WomanCare Global (reproductive health products) and various clinics like WomanCare PC (obstetrics/gynecology) providing care for women at all life stages. Key areas include prenatal care, contraception,, cancer screenings, and wellness. ', 'category_1770376158.png'),
(6, 'baby care', 'Baby care refers to the comprehensive, 24-hour supervision, nurturing, and protection of children from birth to age two. It involves essential, daily tasks such as feeding, diapering, bathing, and monitoring health to ensure safety and proper development. Key aspects include skin-to-skin contact, maintaining a hygienic environment, supporting the head/neck, and ensuring safe sleep practices. ', 'category_1770376473.png'),
(7, 'Oral care', 'Mouth care (or oral hygiene) is the daily practice of cleaning the mouth—including brushing, flossing, and rinsing—to maintain oral health by removing plaque, reducing bacteria, preventing infections, and protecting against tooth decay and gum disease. It is essential for systemic health, as it prevents diseases like pneumonia and supports management of diabetes and cardiovascular issues. ', 'category_1770376484.png'),
(8, 'Pain-relief', 'Pain relief, or analgesia, refers to the reduction or management of physical discomfort using medication, therapies, or lifestyle changes. It works by blocking pain signals to the brain, reducing inflammation, or soothing muscles. Common methods include over-the-counter (OTC) medications (e.g., ibuprofen, acetaminophen), prescription drugs, and non-pharmacological approaches like heat therapy, exercise, or acupuncture. ', 'category_1770376671.png'),
(13, 'Allergy', 'Allergies are immune system overreactions to normally harmless environmental substances, known as allergens, causing symptoms ranging from mild discomfort (sneezing, itching) to severe, life-threatening reactions (anaphylaxis). The immune system produces IgE antibodies, releasing chemicals like histamine that cause inflammation in the nose, eyes, skin, or lungs. Common triggers include pollen, food, pet dander, mold, and insect venom. ', 'category_1770376572.png'),
(14, 'Antibiotic', 'Antibiotics are powerful antimicrobial medicines used to treat and prevent infections caused exclusively by bacteria, either by killing them or inhibiting their growth. They work by targeting specific bacterial structures, such as cell walls or protein synthesis, without harming human cells. Crucially, they do not treat viruses, such as colds or influenza. ', 'category_1770376582.png'),
(16, 'Eye Care', 'Eye care comprises the range of services, behaviors, and medical interventions designed to maintain eye health, protect vision, and treat ocular diseases. It includes daily habits like wearing sunglasses, routine comprehensive exams, and professional treatments, such as prescribing lenses, managing conditions like cataracts or glaucoma, and providing surgical procedures. ', 'category_1770376593.png'),
(18, 'Infection', 'An infection is the invasion, survival, and multiplication of harmful microorganisms—such as bacteria, viruses, fungi, or parasites—within the body’s tissues. These pathogens disrupt normal bodily functions, often triggering an immune response, inflammation, and symptoms like fever, pain, or fatigue. Infections can spread through direct contact, contaminated surfaces, or bodily fluids. ', 'category_1770376793.png'),
(21, 'Skin Care', 'Skin care is the daily practice of cleansing, treating, and protecting the skin to maintain its health, enhance appearance, and prevent issues like acne, dryness, or sun damage. A foundational routine includes a cleanser, moisturizer, and sunscreen, often supplemented by toners, serums, or exfoliants tailored to specific skin types. ', 'category_1770630736.png');

-- --------------------------------------------------------

--
-- Table structure for table `ep_message`
--

CREATE TABLE `ep_message` (
  `msg_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `message` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_message`
--

INSERT INTO `ep_message` (`msg_id`, `name`, `email`, `subject`, `message`) VALUES
(1, 'vidhi', 'v@gmail.com', 'Medicine Expired', 'it Gives damage products.'),
(5, 'Priyal', 'admin@gmail.com', 'Medicine excellent', 'very good product'),
(7, 'abc', 'admin@gmail.com', 'vitamis', 'wqqqqqwqwqwqw'),
(9, 'Vrutti Patel', 'vruttin@gmail.com', 'Can you Any Suggestion for Skin Care Product?', 'I want to buy skin brightten cream , so give the best suggetion for me?'),
(10, 'Priyanshu Patel', 'priyanshup0022@gmail.com', 'Inquiry about Offers', 'Any Offer Exist in this month?');

-- --------------------------------------------------------

--
-- Table structure for table `ep_orders_items`
--

CREATE TABLE `ep_orders_items` (
  `i_id` int(11) NOT NULL,
  `o_id` int(11) NOT NULL,
  `p_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `qty` int(50) NOT NULL,
  `price` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_orders_items`
--

INSERT INTO `ep_orders_items` (`i_id`, `o_id`, `p_id`, `u_id`, `qty`, `price`) VALUES
(2, 3, 25, 15, 2, 40),
(3, 3, 27, 15, 3, 60),
(4, 3, 31, 15, 2, 75),
(8, 5, 31, 12, 1, 75),
(9, 5, 26, 12, 1, 120),
(10, 6, 34, 31, 1, 120),
(11, 6, 35, 31, 2, 110),
(12, 8, 47, 13, 1, 95),
(13, 8, 46, 13, 1, 120),
(14, 8, 45, 13, 1, 500),
(15, 8, 30, 13, 1, 130),
(16, 8, 27, 13, 1, 60),
(17, 8, 49, 13, 1, 250);

-- --------------------------------------------------------

--
-- Table structure for table `ep_orders_master`
--

CREATE TABLE `ep_orders_master` (
  `o_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `mobile` int(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `district` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `zip` int(10) NOT NULL,
  `oder_date` date NOT NULL DEFAULT current_timestamp(),
  `total_amount` int(50) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_status` varchar(50) NOT NULL DEFAULT 'pending',
  `order_status` varchar(50) NOT NULL DEFAULT 'Placed',
  `address` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_orders_master`
--

INSERT INTO `ep_orders_master` (`o_id`, `u_id`, `fname`, `lname`, `mobile`, `email`, `city`, `district`, `country`, `zip`, `oder_date`, `total_amount`, `payment_method`, `payment_status`, `order_status`, `address`) VALUES
(3, 15, 'Naksh', 'Patel', 2147483647, 'naksh@gmail.com', 'surat', 'Surat', 'India', 394550, '2026-01-28', 460, 'Bank', 'paid', 'delivered', 'Bhimpore'),
(5, 12, 'vidhi', 'patel', 2147483647, 'vidhi8511021@gmail.com', 'surat', 'Surat', 'India', 394550, '2026-02-04', 245, 'COD', 'pending', 'Placed', 'Bhimpore'),
(6, 31, 'vrutti', 'shah', 2147483647, 'vidhitemp23@gmail.com', 'Canada', 'Mumbai', 'US', 741852, '2026-02-05', 390, 'Bank', 'paid', 'confirmed', 'US'),
(8, 13, 'Miti', 'Patel', 2147483647, 'vidhitemp23@gmail.com', 'surat', 'Surat', 'India', 741852, '2026-02-09', 1155, 'COD', 'paid', 'delivered', 'Bhimpore, Surat');

-- --------------------------------------------------------

--
-- Table structure for table `ep_products`
--

CREATE TABLE `ep_products` (
  `p_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(10000) NOT NULL,
  `stock` int(20) NOT NULL,
  `price` int(20) NOT NULL,
  `image` varchar(100) NOT NULL,
  `c_id` int(11) NOT NULL,
  `expiry_date` date NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_products`
--

INSERT INTO `ep_products` (`p_id`, `name`, `description`, `stock`, `price`, `image`, `c_id`, `expiry_date`, `status`) VALUES
(24, 'Amoxicillin 500 mg', 'Antibiotic used to treat bacterial infections of the throat, ear, skin, and urinary tract.', 45, 85, 'product_1768977697.png', 8, '2026-11-30', 'Active'),
(25, 'Cetirizine 10 mg', 'Antihistamine used to relieve allergy symptoms like sneezing, itching, and runny nose.', 45, 40, 'product_1768977898.png', 13, '2027-10-15', 'Active'),
(26, 'Azithromycin 500 mg', 'Used to treat respiratory, skin, and other bacterial infections.', 45, 120, 'product_1768978118.png', 14, '2027-02-28', 'Active'),
(27, 'Metformin 500 mg', 'Helps control blood sugar levels in patients with Type 2 diabetes.', 39, 60, 'product_1768978298.png', 1, '2027-08-21', 'Active'),
(29, 'Ibuprofen 400 mg', 'Anti-inflammatory medicine used for pain, swelling, and fever.', 40, 55, 'product_1768978542.png', 8, '2027-01-31', 'Active'),
(30, 'Benadryl Cough Syrup ', 'Baby care refers to the comprehensive, 24-hour supervision, nurturing, and protection of children from birth to age two. It involves essential, daily tasks such as feeding, diapering, bathing, and monitoring health to ensure safety and proper development. Key aspects include skin-to-skin contact, maintaining a hygienic environment, supporting the head/neck, and ensuring safe sleep practices. ', 19, 130, 'product_1770373492.png', 6, '2026-06-30', 'Active'),
(31, 'Vitamin C Tablets', 'Boosts immunity and supports overall health.Ascorbic acid (vitamin C) is an antioxidant medication t', 50, 75, 'product_1768978861.png', 3, '2027-12-31', 'Active'),
(32, 'Glimepiride 2 mg', 'Glimepiride is used to treat high blood sugar levels caused by type 2 diabetes. It may be used alone', 20, 75, 'product_1768979210.png', 1, '2026-09-30', 'Active'),
(33, 'Pantoprazole 40 mg', 'Pantoprazole 40mg reduces stomach acid to treat conditions like GERD (acid reflux/heartburn), erosive esophagitis (esophagus damage from acid), peptic ulcers (stomach/duodenal ulcers), and Zollinger-Ellison syndrome (excessive acid production). It\'s a proton pump inhibitor (PPI) that blocks acid production, providing relief from symptoms like heartburn, regurgitation, and promoting healing, often taken before meals', 30, 96, 'product_1768979504.png', 2, '2026-09-20', 'Active'),
(34, 'Digene Antacid Syrup', 'Provides quick relief from indigestion and gas.', 4, 120, 'product_1768981376.png', 2, '2026-07-31', 'In-Active'),
(35, 'Becosules Capsules', 'Vitamin B-complex supplement for energy and immunity.', 48, 110, 'product_1768981625.png', 3, '2027-11-30', 'Active'),
(36, 'Ketoconazole Shampoo', 'Ketoconazole shampoo is an antifungal treatment for scalp conditions like stubborn dandruff, seborrheic dermatitis (flaky, itchy scalp), and tinea versicolor, working by killing or stopping the growth of fungus or yeast. It helps reduce itching, flaking, and irritation, promoting a healthier scalp environment, and is available over-the-counter (OTC) in lower strengths and by prescription (2%) for more severe cases, but it\'s usually used a few times a week, not daily, and should be left on the scalp for a few minutes before rinsing', 30, 185, 'product_1768984598.png', 4, '2027-10-31', 'Active'),
(37, 'Vitamin E Capsules', 'Vitamin E capsules are used primarily as powerful antioxidants to protect cells from damage, support immune function, promote healthy skin and hair, aid in healing, and support overall organ health (brain, eyes, blood cells) by fighting free radicals from pollution and stress, often used orally or topically for skin.', 60, 200, 'product_1770446555.png', 4, '2027-12-31', 'Active'),
(38, 'Paracetamol 500 mg', 'Paracetamol (acetaminophen) is a common, over-the-counter analgesic and antipyretic used to treat mild-to-moderate pain (headaches, muscle aches, toothaches) and reduce fever', 50, 90, 'product_1769073783.png', 8, '2027-12-31', 'Active'),
(44, 'acetaminophen', 'Temporarily relieves pain (headaches, backaches, arthritis, toothaches) and reduces fever.', 70, 200, 'product_1770207211.png', 8, '2027-02-12', 'Active'),
(45, 'Corticosteroid eye drops', 'Eye care comprises the range of services, behaviors, and medical interventions designed to maintain eye health, protect vision, and treat ocular diseases. It includes daily habits like wearing sunglasses, routine comprehensive exams, and professional treatments, such as prescribing lenses, managing conditions like cataracts or glaucoma, and providing surgical procedures. ', 49, 500, 'product_1770447521.png', 16, '2028-12-12', 'Active'),
(46, 'AllerSafe Antihistamine Tablets', 'AllerSafe Antihistamine Tablets provide fast and effective relief from common allergy symptoms such as sneezing, runny nose, itchy eyes, skin rashes, and nasal congestion. The non-drowsy formula helps you stay active throughout the day while protecting your body from seasonal and environmental allergens like dust, pollen, and pet hair. Suitable for daily use and gentle on the stomach.', 49, 120, 'product_1770453091.png', 13, '2028-10-02', 'Active'),
(47, 'ColdRelief Allergy Syrup', 'Cold relief allergy syrups, such as Allercet Cold Syrup, Benadryl, and Children\'s ZYRTEC, typically combine antihistamines (like Chlorpheniramine or Cetirizine) with decongestants (like Phenylephrine) to relieve symptoms like sneezing, runny nose, congestion, and watery eyes. These syrups are used for both common cold and allergy symptoms. ', 49, 95, 'product_1770453440.png', 13, '2027-02-20', 'Active'),
(48, 'NasalClear Allergy Spray', 'Instantly clears blocked nose and reduces nasal inflammation caused by allergies. Helps in easy breathing and long-lasting comfort.', 50, 180, 'product_1770453608.png', 13, '2026-05-22', 'Active'),
(49, 'SkinCalm Anti-Allergy Cream', 'What is Skincalm Bite and Sting Relief 1% Cream. Used to reduce inflammation in a variety of inflammatory skin conditions, such as: mild to moderate eczema. dermatitis caused by irritants or allergens.', 49, 250, 'product_1770454550.png', 13, '2026-04-23', 'Active'),
(50, 'EyePure Anti-Allergy Eye Drops', 'Reduces eye redness, itching, and watering due to dust and pollen allergies. Gentle and safe for daily use.', 50, 110, 'product_1770454720.png', 13, '2026-09-30', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `ep_review`
--

CREATE TABLE `ep_review` (
  `review_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `title` varchar(50) NOT NULL,
  `description` varchar(100) NOT NULL,
  `rate` int(50) NOT NULL,
  `p_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_review`
--

INSERT INTO `ep_review` (`review_id`, `u_id`, `title`, `description`, `rate`, `p_id`) VALUES
(1, 12, 'very good product', 'your medicines are too good,and it is very helpfull.', 5, 29),
(3, 12, 'Awsome Product', 'Azithromycin 500 mg worked really well for me. I noticed improvement within a short time, and my inf', 5, 26),
(4, 28, 'Very Nice', 'This antihistamine works very effectively in relieving allergy symptoms like sneezing, itching, and ', 5, 25),
(6, 31, 'Nice', 'very Nice', 4, 24),
(7, 31, 'Bad Quality', 'Very Bad Quality of this product. Packet is already Expired.😡', 1, 26),
(8, 33, 'very Good', 'Very effective medicine for headache and body pain. It works quickly and gives good relief. Packagin', 4, 29),
(9, 33, 'Good', 'The medicine works fine for mild pain, but it takes a little longer to show effect. Packaging and de', 3, 29),
(10, 34, 'Average Experience', 'The medicine provides only mild pain relief and doesn’t last very long. I had to take it again after', 2, 29),
(11, 34, 'Expired ', 'Expired item received', 1, 29),
(12, 26, 'Not Bad', 'Product Usefull, ', 3, 29),
(13, 26, 'good', 'very good..................', 4, 29),
(14, 26, 'vitamis', 'Good', 3, 29),
(15, 26, 'vitamis', 'Good', 3, 29),
(16, 26, 'Very Helpfull Product', 'So effective this product I got. It is very good to use and helpfull for me.', 4, 25),
(17, 26, 'Very Helpfull Product', 'So effective this product I got. It is very good to use and helpfull for me.', 4, 25);

-- --------------------------------------------------------

--
-- Table structure for table `ep_users`
--

CREATE TABLE `ep_users` (
  `u_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile` int(20) NOT NULL,
  `dob` date NOT NULL,
  `address` varchar(50) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `image` varchar(500) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'customer',
  `token` varchar(100) DEFAULT NULL,
  `expity_token` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ep_users`
--

INSERT INTO `ep_users` (`u_id`, `name`, `password`, `email`, `mobile`, `dob`, `address`, `gender`, `image`, `role`, `token`, `expity_token`) VALUES
(11, 'admin', '$2y$10$wF/wbhl6hZC9lGKKZD81feCy/ateuAWkg9pBHI3kVrn7TaVtp4yzW', 'admin@gmail.com', 2147483647, '2004-06-05', 'Bhimpore , Surat', 'on', 'user.jpg', 'admin', '6108d56a250a792eca669204ed1142046caab49fb47afdbc61ccb7b8287e0b6b', '2026-01-29 11:07:10'),
(12, 'vidhi Patel', '$2y$10$mAqlxDTwydRiNYNxhLoJjOqVGAaRMBHTAMlGe/QRWIQEu8lbJv9uO', 'vidhi8511021@gmail.com', 2147483647, '2004-06-05', 'Bhimpore, Surat', 'Female', 'user.jpg', 'customer', NULL, NULL),
(13, 'Miti', '$2y$10$5OeGl8OFSozyH8o/mYEya.8Bg5krd9XPztLH77iLb3CRp.ZRIqa/.', 'miti@gmail.com', 1234567890, '2019-01-15', 'Dumas', 'Female', 'user1770619289.jpg', 'customer', NULL, NULL),
(14, 'Sikha', '$2y$10$SJMCmsPjWtLJKprItuZj7Om60u/QRyrKJguMoqRMaIM9DAuM9EsOi', 'sikha@gmail.com', 2147483647, '2025-12-30', 'asa', 'Female', 'user.jpg', 'customer', NULL, NULL),
(15, 'Naksh Patel', '$2y$10$xzzw.RXjkbRbnmFa38YdBuo7UKqB9geTCb5XA3BeOTVMOpG3ZEyzu', 'naksh@gmail.com', 2147483647, '2019-04-15', 'Surat', 'Male', 'user.jpg', 'customer', NULL, NULL),
(21, 'Priyanshu Patel', '$2y$10$WPlBcX8QZZ92K2AQd.zRh.hAaJc7.N4tW0bEU/bV/MjUToKz0A8Au', 'priyanshup0022@gmail.com', 2147483614, '2000-02-22', 'Bhimpore, Surat', 'male', 'user1770288815.jpg', 'admin', NULL, NULL),
(24, 'Priyanshu Patel 01', '$2y$10$McWdfndMFLjnDiM9Vh4l/OsSAUbL0ce1GVL.zmTi6/FBwPQ8AWfV2', 'vidhi8511021@gmail.com', 2147483647, '2001-06-05', 'surat', 'Female', 'user.jpg', 'customer', NULL, NULL),
(26, 'Vidhi Viralbhai Patel', '$2y$10$sb4.PAceyVgC.UudFNYFuOWtDdwAyVClWSX/pZqcZnH0vBa5cqEMe', 'vidhi8511021@gmail.com', 1515232369, '2008-05-06', 'Surat', 'Female', 'user.jpg', 'customer', NULL, NULL),
(27, 'Vidhi Viralbhai Patel', '$2y$10$GAcOB9AgsM.3W8jkRYUDR.43rhGNLaJt9uLnhurI7uYA3laceJ8ei', 'vidhi8511021@gmail.com', 1515232369, '2008-05-06', 'Surat', 'Female', 'user.jpg', 'customer', NULL, NULL),
(28, 'Smruti Navik', '$2y$10$kzQuYAQ4fF/Na/Nm36R7SOaO5bIKMZHNNKj55rCrMnByMz75VAgh.', 'vidhi8511021@gmail.com', 2147483647, '2004-02-03', 'Surat', 'Female', 'user.jpg', 'customer', NULL, NULL),
(31, 'Vrutti Patel', '$2y$10$sXByPVhlrwz9YnhHqeK/feGKC/VA2wP2KJJU7Z0/7w5dEcnEMpbO2', 'vidhitemp23@gmail.com', 2147483647, '2004-08-05', 'Katargaam', 'Female', 'user1770287813.jpg', 'customer', NULL, NULL),
(32, 'kalpana patel', '$2y$10$bASysuJU/qYMDdlPJ0Yi5.DsPFI2lDhSRM9mxAHqmX.CDsfLL2gMS', 'vidhitemp23@gmail.com', 2147483647, '2007-06-05', 'Dumas', 'Female', 'user1770627138.png', 'customer', NULL, NULL),
(33, 'Sikha Patel', '$2y$10$c6lr90Xg5AQSk8Y/4DFq7uPwTwJTsI4TrUOvnFXVi1oKE0nycF.9C', 'vidhitemp23@gmail.com', 2147483647, '2007-05-08', 'Dindoli', 'Female', 'user.jpg', 'customer', NULL, NULL),
(34, 'Naksh v. Patel', '$2y$10$9vpwfUaLHyXrcOYA6HAfQe8yjI4X0.iIusIPhLuF2vuuYJ3Yj1XIO', 'vidhitemp23@gmail.com', 2147483647, '2017-08-09', 'Surat', 'Male', 'user.jpg', 'customer', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ep_cart`
--
ALTER TABLE `ep_cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `FK_product` (`p_id`);

--
-- Indexes for table `ep_category`
--
ALTER TABLE `ep_category`
  ADD PRIMARY KEY (`c_id`);

--
-- Indexes for table `ep_message`
--
ALTER TABLE `ep_message`
  ADD PRIMARY KEY (`msg_id`);

--
-- Indexes for table `ep_orders_items`
--
ALTER TABLE `ep_orders_items`
  ADD PRIMARY KEY (`i_id`),
  ADD KEY `fk_order` (`o_id`),
  ADD KEY `fk_products` (`p_id`),
  ADD KEY `fk_users` (`u_id`);

--
-- Indexes for table `ep_orders_master`
--
ALTER TABLE `ep_orders_master`
  ADD PRIMARY KEY (`o_id`),
  ADD KEY `fk_order_user` (`u_id`);

--
-- Indexes for table `ep_products`
--
ALTER TABLE `ep_products`
  ADD PRIMARY KEY (`p_id`);

--
-- Indexes for table `ep_review`
--
ALTER TABLE `ep_review`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `FK_review` (`u_id`),
  ADD KEY `FK_revProduct` (`p_id`);

--
-- Indexes for table `ep_users`
--
ALTER TABLE `ep_users`
  ADD PRIMARY KEY (`u_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ep_cart`
--
ALTER TABLE `ep_cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `ep_category`
--
ALTER TABLE `ep_category`
  MODIFY `c_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `ep_message`
--
ALTER TABLE `ep_message`
  MODIFY `msg_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `ep_orders_items`
--
ALTER TABLE `ep_orders_items`
  MODIFY `i_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `ep_orders_master`
--
ALTER TABLE `ep_orders_master`
  MODIFY `o_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ep_products`
--
ALTER TABLE `ep_products`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `ep_review`
--
ALTER TABLE `ep_review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `ep_users`
--
ALTER TABLE `ep_users`
  MODIFY `u_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ep_cart`
--
ALTER TABLE `ep_cart`
  ADD CONSTRAINT `FK_product` FOREIGN KEY (`p_id`) REFERENCES `ep_products` (`p_id`);

--
-- Constraints for table `ep_orders_items`
--
ALTER TABLE `ep_orders_items`
  ADD CONSTRAINT `fk_users` FOREIGN KEY (`u_id`) REFERENCES `ep_users` (`u_id`);

--
-- Constraints for table `ep_orders_master`
--
ALTER TABLE `ep_orders_master`
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`u_id`) REFERENCES `ep_users` (`u_id`);

--
-- Constraints for table `ep_review`
--
ALTER TABLE `ep_review`
  ADD CONSTRAINT `FK_revProduct` FOREIGN KEY (`p_id`) REFERENCES `ep_products` (`p_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
