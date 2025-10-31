# Crisis Management SQL Database

## Overview
A comprehensive SQL-based data architecture for tracking crisis events, affected regions, resource allocations, and humanitarian organization responses. Includes analytical and stored procedure scripts for performance and impact analysis.

## Features
- Relational schema with full referential integrity  
- ETL-ready bulk CSV imports  
- Analytical queries using CTEs, RANK, and window functions  
- Stored procedure for response efficiency assessment  

## File Structure
| Folder | Description |
|---------|-------------|
| `schema/` | SQL script to create database schema |
| `data/` | Scripts for bulk inserting CSV data |
| `queries/` | Analytical queries and insights |
| `procedures/` | Stored procedures for summaries and reporting |

## Getting Started
1. Run `schema/01_create_crisis_management_schema.sql`
2. Load data using `data/02_bulk_insert_data.sql`
3. Execute analysis and procedures from `queries/` and `procedures/`

## Example Use
```sql
EXEC GetCrisisResponseSummary @CrisisID = 1;