-- phpMyAdmin SQL Dump
-- version 4.0.4
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Oct 26, 2024 at 10:06 AM
-- Server version: 5.6.12-log
-- PHP Version: 5.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `crop`
--
CREATE DATABASE IF NOT EXISTS `crop` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `crop`;

-- --------------------------------------------------------

--
-- Table structure for table `bid`
--

CREATE TABLE IF NOT EXISTS `bid` (
  `sname` text NOT NULL,
  `cid` text NOT NULL,
  `cname` text NOT NULL,
  `bname` text NOT NULL,
  `bprice` int(11) NOT NULL,
  `bvalue` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `status` text NOT NULL,
  `lservice` text NOT NULL,
  `lamt` int(11) NOT NULL,
  `tamt` int(11) NOT NULL,
  `ddate` text NOT NULL,
  `reqid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`reqid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `buyer`
--

CREATE TABLE IF NOT EXISTS `buyer` (
  `bname` text NOT NULL,
  `addr` text NOT NULL,
  `city` text NOT NULL,
  `mno` text NOT NULL,
  `emailid` text NOT NULL,
  `pwd` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE IF NOT EXISTS `payment` (
  `cdate` date NOT NULL,
  `sname` text NOT NULL,
  `cid` text NOT NULL,
  `cname` text NOT NULL,
  `bname` text NOT NULL,
  `price` int(11) NOT NULL,
  `cno` text NOT NULL,
  `amt` int(11) NOT NULL,
  `lservice` text NOT NULL,
  `lamt` int(11) NOT NULL,
  `tamt` int(11) NOT NULL,
  `ddate` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `predict`
--

CREATE TABLE IF NOT EXISTS `predict` (
  `sname` text NOT NULL,
  `cid` text NOT NULL,
  `bvalue` int(11) NOT NULL,
  `bname` text NOT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE IF NOT EXISTS `product` (
  `sname` text NOT NULL,
  `cid` text NOT NULL,
  `cname` text NOT NULL,
  `base_price` int(11) NOT NULL,
  `current_bid` int(11) NOT NULL,
  `cimage` varchar(200) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `seller`
--

CREATE TABLE IF NOT EXISTS `seller` (
  `sname` text NOT NULL,
  `addr` text NOT NULL,
  `city` text NOT NULL,
  `mno` text NOT NULL,
  `emailid` text NOT NULL,
  `pwd` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `sugg`
--

CREATE TABLE IF NOT EXISTS `sugg` (
  `bname` text NOT NULL,
  `sugg` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
