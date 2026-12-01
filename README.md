# 🎬 Sakila to Streaming Service Database Modernization

A relational database design and **PostgreSQL** implementation project that modernizes the classic DVD rental database (**Sakila**) into a modern **Video-on-Demand (VoD) Streaming Service** architecture.

## 📌 Overview
Traditional physical rental schemas (focused on physical stores, staff, and DVD inventory) do not support modern digital streaming requirements. This project transforms the Sakila schema into an 18-entity normalized database tailored for subscription management, multi-profile accounts, adaptive bitrate tracking, regional content licensing, and user engagement analytics.

## 🏗️ Key Architectural Features
* **Multi-Profile & Subscription Management:** Separates `accounts` from `user_profiles` (including kids' profile flags) and manages tiered `plans` and `subscriptions`.
* **Unified Content Catalog:** Replaces `film` with `content` to support both standalone movies and multi-season `series` with individual `episodes`, linked via many-to-many `genres`.
* **Regional Licensing & Geo-Restriction:** Replaces physical `inventory` with `licenses`, `regions`, and `content_providers`, tracking active licensing windows and DRM/encryption metadata (`Widevine`, `PlayReady`, `AES-128`, `AES-256`).
* **Streaming Sessions & QoE Telemetry:** Replaces `rental` with `streaming_sessions` and granular `play_events` (`PLAY`, `PAUSE`, `RESUME`, `SEEK`, `STOP`) to monitor Quality of Experience (QoE) and `bitrate_kbps` across devices.
* **User Activity & Playlists:** Tracks viewing progress via `watch_history` and ordered user-curated collections via `playlists` and `playlist_items`.

## 🔄 Sakila to Streaming DB Mapping Summary
| Legacy Sakila Entity | Modernized Entity | Action | Rationale |
| :--- | :--- | :--- | :--- |
| `customer` | `accounts` & `user_profiles` | Transform | Supports multi-profile streaming under a single billing account. |
| `film` | `content` | Transform | Unified catalog supporting both `MOVIE` and `SERIES` types. |
| `category` / `film_category` | `genres` / `content_genres` | Transform | Preserves many-to-many content categorization. |
| `language` | `content.language` | Merge | Simplified as a direct attribute to avoid unnecessary lookup joins. |
| `inventory` | `licenses` | Transform | Shifts from physical disc tracking to regional digital distribution rights. |
| `rental` | `streaming_sessions` | Transform | Tracks playback sessions, bitrate, and completion status instead of disc loans. |
| `country` | `regions` | Transform | Simplified to support geo-restriction and regional licensing rules. |
| `store`, `staff`, `address`, `city`, `actor`, `payment` | — | Drop | Physical store operations and legacy payment partitions are out of scope. |

## 🗺️ Entity Relationship Diagram (ERD)
* **Interactive Diagram:** [View on dbdiagram.io](https://dbdiagram.io/d/Database-Technology-Project-6abd0105abcc87fb7ab26b5b)

## 🗂️ Repository Structure
```text
sakila-streaming-db/
├── README.md                 # Project documentation
├── docs/
│   ├── report.pdf            # Full design report & query screenshots
│   └── erd.png               # Crow's Foot ERD diagram
└── sql/
    ├── 01_schema_ddl.sql     # DDL for all 18 tables, constraints, and analytic indexes
    ├── 02_sample_data.sql    # Realistic seed data across all entities
    └── 03_analytics.sql      # Analytical & feature queries (DAU, QoE, Retention, Churn, Geo-licensing)
