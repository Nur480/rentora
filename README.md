# Rentora

A peer-to-peer rental platform for fashion accessories, allowing users to rent and lend dresses, jewellery, shoes, and handbags with secure payments, refundable deposits, delivery tracking, and automated late/damage fee calculation.

# Accessory Rental Website

## 🔗 Project Links

- [Figma Design](https://www.figma.com/proto/qmlziCASoFnHcxZY5MS6Pu/Rentora?node-id=0-1&t=o6cHyMMYTeuilA7r-1)
- [Slack Channel](https://rentora-talk.slack.com/archives/C0CS3SFCH0A)
- [Jira Board](https://rentora.atlassian.net/jira/software/projects/RENT/boards/1?filter=&groupBy=none&sprint=&atlOrigin=eyJpIjoiOGFhY2RiOTNlY2I1NDBmYjk2NWJhY2FiZDk2NDQ3NjAiLCJwIjoiaiJ9)
- [lib/main.dart](./lib/main.dart)
- [Supabase Dashboard](https://supabase.com/dashboard/project/dzvizkcrqjoaxbgdjsat)
## 1. Project Overview

The Rentora is a platform designed to connect individuals who want to rent fashion accessories with individuals who own and wish to rent out their items.

The platform provides a centralized space where users can explore, list, and rent a variety of fashion accessories, including dresses, handbags, shoes, jewellery, and other occasion-related accessories.

Instead of purchasing expensive accessories for occasional use, customers can rent items for a limited period. Similarly, owners can make their unused accessories available to others through the platform.

The system aims to make accessories rental more convenient, organized, and reliable by providing features for item listings, availability management, rental bookings, return tracking, and condition reporting.

## 2. Problem Statement

Many people purchase expensive fashion accessories for special occasions, even when they may only need them for a short period. This can result in unnecessary expenses and limited use of purchased items.

At the same time, individuals who own accessories that are rarely used have limited opportunities to make them available for rental. Existing informal rental arrangements through social media and personal contacts can also create difficulties in checking availability, managing bookings, ensuring item conditions, and tracking returns.

There is a need for a centralized platform that simplifies the process of renting and sharing fashion accessories while providing better organization, transparency, and convenience for both owners and renters.

## 3. Proposed Solution

The proposed system provides an online platform where owners can list their fashion accessories for rent, while customers can browse available items, view their details, and make rental bookings.

The system manages rental periods, prevents overlapping bookings, updates item availability, and provides features for monitoring rental and return statuses.

It also includes condition reporting, delivery and return status tracking, and notifications to help users manage their rental activities.

Through this platform, the system promotes affordable access to fashion accessories and encourages the reuse of existing items.

## 4. Project Objectives

- Develop a centralized platform for fashion accessories rental.
- Connect accessory owners with individuals interested in renting items.
- Provide convenient browsing and searching of available accessories.
- Simplify the rental booking and management process.
- Prevent overlapping bookings through availability management.
- Maintain rental and return records.
- Improve transparency through item condition reports.
- Encourage the reuse of fashion accessories through a sharing-based system.

## 5. Main Features

### 5.1 User Registration and Authentication
- User registration and login.
- Secure account access.
- User profile management.
- Role-based access to system features.

### 5.2 Accessories Listings
- Owners can create and manage accessory listings.
- Upload item images.
- Provide item names, descriptions, categories, and rental information.
- Update or remove existing listings.
- Manage item availability.

### 5.3 Search and Browsing
- Browse available accessories.
- Search for items by name.
- Filter accessories by category and rental price.
- View item descriptions, images, and rental details.
- Check item availability.

### 5.4 Rental Booking Management
- Submit rental booking requests.
- Select the required rental period.
- Restrict rental duration to a maximum of five days.
- Prevent overlapping bookings for the same item.
- View booking details and rental status.
- Manage booking requests.

### 5.5 Rental and Return Management
- Monitor active and completed rentals.
- Maintain rental and return status.
- Update item availability after rental completion.
- Provide return reminders.
- Record return information.

### 5.6 Item Condition Reporting
- Record the condition of accessories before and after rental.
- Report damaged, stained, or incorrectly returned items.
- Maintain condition reports for rental transparency.

### 5.7 Delivery and Return Tracking
- Maintain delivery and return status information.
- Provide updates regarding item handover and return.
- Help users keep track of rental activities.

### 5.8 Notifications and Reminders
- Booking status notifications.
- Rental period reminders.
- Return deadline reminders.
- Updates regarding rental and return activities.

### 5.9 Admin Management
- Manage user accounts.
- Monitor accessory listings.
- Manage reported issues and complaints.
- Monitor rental activities.
- Maintain overall platform administration.

## 6. User Roles

The system supports the following user roles:

| User Role | Responsibilities |
|---|---|
| Owner | Lists accessories, manages item information, controls availability, and handles rental requests. |
| Renter | Searches for accessories, views listings, submits booking requests, and manages rentals and returns. |
| Admin | Manages users, monitors listings, handles complaints, and oversees platform activities. |

## 7. Rental Rules and Policies

The system follows specific rental rules to maintain an organized rental process:

1. The maximum rental duration is five days.
2. An item cannot have overlapping rental bookings.
3. Item availability must be updated according to booking and return status.
4. Rental and return information must be maintained.
5. Item condition should be recorded before and after rental.
6. Late returns and damaged items are handled according to the platform's rental policies.
7. Owners should provide accurate item descriptions and images.

## 8. System Workflow

The general workflow of the system is as follows:

1. Users register or log in to the platform.
2. Owners create listings for their available accessories.
3. Customers browse or search for accessories.
4. Customers view item details and availability.
5. Interested customers submit rental booking requests.
6. Owners manage incoming rental requests.
7. The rental process proceeds according to the booking details.
8. Rental and return statuses are updated.
9. Item condition is recorded when the rental is completed.
10. The item becomes available for future bookings when eligible.

## 9. Project Scope

### In Scope
- Web-based accessories rental platform.
- User registration and authentication.
- Owner and renter management.
- Accessories listing and browsing.
- Search and filtering functionality.
- Rental booking management.
- Availability management.
- Rental duration restrictions.
- Return tracking and reminders.
- Item condition reporting.
- Admin management.

### Out of Scope
- Native Android and iOS applications.
- Direct management of physical delivery services.
- Integration with external delivery companies.
- Advanced AI-based recommendation systems.
- Automated physical inspection of accessories.
- Advanced third-party service integrations.

## 10. Technology Stack

The technologies used in the project will be documented according to the final implementation.

| Component | Technology |
|---|---|
| UI/UX Design | Figma |
| Version Control | Git |
| Project Repository | GitHub |
| Team Communication | Slack |
| Database | Firebase |
| Frontend | Dart Flutter |

## 11. UI/UX Design and Prototype

The user interface and interactive prototype are designed using Figma.

The design focuses on:
- Simple and user-friendly navigation.
- Clean and modern layouts.
- Consistent typography and color schemes.
- Organized accessory listings.
- Easy booking and rental management.
- Responsive web interface design.


## 12. Future Enhancements

Possible future improvements include:

- Advanced accessory recommendation features.
- Improved search and filtering options.
- Enhanced user verification.
- More detailed rental history.
- Improved notification and reminder functionality.
- Better condition verification and reporting.
- Expansion to additional fashion and lifestyle rental categories.

---

## 13. License

This project is developed for academic purposes as part of a university semester project.

All rights reserved by the project team.
