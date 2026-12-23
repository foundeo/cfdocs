# CFSQLType Cheatsheet

A reference for ColdFusion `CFSQLType` values, their corresponding JDBC types, and common database column types in IBM Db2, Oracle Database, and Microsoft SQL Server.

Adapted from the [Adobe ColdFusion documentation][docs], [IBM Db2 documentation][db2-jdbc], [Oracle JDBC documentation][oracle-jdbc], and [Microsoft JDBC Driver documentation][mssql-jdbc].

> [!NOTE]
> Database mappings are not necessarily one-to-one. The JDBC column identifies the corresponding JDBC type, while the database columns list common compatible types. Support varies by CFML engine, version, JDBC driver, and database configuration. Not all listed types are supported directly by `cfqueryparam`. `N/A` indicates that no direct mapping is listed.

| `CF_SQL_*`             | JDBC             | Db2                                 | Oracle                    | SQL Server                                      |
| ---------------------- | ---------------- | ----------------------------------- | ------------------------- | ----------------------------------------------- |
| `CF_SQL_ARRAY`         | `ARRAY`          | N/A                                 | `VARRAY`, nested table[^1] | N/A                                            |
| `CF_SQL_BIGINT`        | `BIGINT`         | `BIGINT`                            | `NUMBER(19)`              | `bigint`                                        |
| `CF_SQL_BINARY`        | `BINARY`         | `BINARY`, `CHAR FOR BIT DATA`       | `RAW`                     | `binary`, `rowversion` (`timestamp`)[^2]        |
| `CF_SQL_BIT`           | `BIT`            | N/A                                 | N/A                       | `bit`                                           |
| `CF_SQL_BLOB`          | `BLOB`           | `BLOB`                              | `BLOB`                    | `varbinary(MAX)`[^3], `image` (deprecated)      |
| `CF_SQL_CHAR`          | `CHAR`           | `CHAR`                              | `CHAR`                    | `char`, `uniqueidentifier`                      |
| `CF_SQL_CLOB`          | `CLOB`           | `CLOB`                              | `CLOB`                    | `varchar(MAX)`[^3], `text` (deprecated)         |
| `CF_SQL_DATE`          | `DATE`           | `DATE`                              | `DATE`[^4]                | `date`                                          |
| `CF_SQL_DECIMAL`[^5]   | `DECIMAL`        | `DECIMAL`                           | `NUMBER`                  | `decimal`, `money`, `smallmoney`                |
| `CF_SQL_DISTINCT`      | `DISTINCT`       | Distinct type[^6]                   | N/A                       | N/A                                             |
| `CF_SQL_DOUBLE`        | `DOUBLE`         | `DOUBLE`                            | `BINARY_DOUBLE`, `NUMBER` | `float`[^7]                                     |
| `CF_SQL_FLOAT`         | `FLOAT`          | `FLOAT`, `DOUBLE`                   | `FLOAT`, `BINARY_DOUBLE`  | `float`[^7]                                     |
| `CF_SQL_IDSTAMP`[^8]   | `CHAR`           | `CHAR`                              | `CHAR`                    | `char`, `uniqueidentifier`                      |
| `CF_SQL_INTEGER`       | `INTEGER`        | `INTEGER`                           | `NUMBER(10)`, `INTEGER`   | `int`                                           |
| `CF_SQL_LONGNVARCHAR`  | `LONGNVARCHAR`   | `LONG VARGRAPHIC`, `DBCLOB`         | `NVARCHAR2`, `NCLOB`      | `ntext` (deprecated)[^3], `xml`                 |
| `CF_SQL_LONGVARBINARY` | `LONGVARBINARY`  | `LONG VARCHAR FOR BIT DATA`         | `LONG RAW`                | `image` (deprecated)[^3]                        |
| `CF_SQL_LONGVARCHAR`   | `LONGVARCHAR`    | `LONG VARCHAR`                      | `LONG`                    | `text` (deprecated)[^3]                         |
| `CF_SQL_MONEY`[^9]     | `DOUBLE`         | `DOUBLE`                            | N/A                       | `float`[^9]                                     |
| `CF_SQL_MONEY4`[^9]    | `DOUBLE`         | `DOUBLE`                            | N/A                       | `float`[^9]                                     |
| `CF_SQL_NCHAR`[^10]    | `NCHAR`          | `NCHAR`, `GRAPHIC`                  | `NCHAR`                   | `nchar`                                         |
| `CF_SQL_NCLOB`[^10]    | `NCLOB`          | `NCLOB`, `DBCLOB`                   | `NCLOB`                   | `nvarchar(MAX)`[^3]                             |
| `CF_SQL_NULL`[^11]     | `NULL`           | N/A                                 | N/A                       | N/A                                             |
| `CF_SQL_NUMERIC`[^5]   | `NUMERIC`        | `NUMERIC`                           | `NUMBER`                  | `numeric`                                       |
| `CF_SQL_NVARCHAR`[^10] | `NVARCHAR`       | `NVARCHAR`, `VARGRAPHIC`            | `NVARCHAR2`               | `nvarchar`, `nvarchar(MAX)`[^3]                 |
| `CF_SQL_OTHER`         | `OTHER`          | N/A                                 | N/A                       | N/A                                             |
| `CF_SQL_REAL`          | `REAL`           | `REAL`                              | `BINARY_FLOAT`, `NUMBER`  | `real`                                          |
| `CF_SQL_REFCURSOR`[^12] | `REF_CURSOR`    | N/A                                 | `REF CURSOR`              | N/A                                             |
| `CF_SQL_SMALLINT`      | `SMALLINT`       | `SMALLINT`                          | `NUMBER(5)`, `SMALLINT`   | `smallint`                                      |
| `CF_SQL_SQLXML`        | `SQLXML`         | `XML`                               | `XMLType`                 | `xml`                                           |
| `CF_SQL_STRUCT`        | `STRUCT`         | N/A                                 | Object type[^1]           | N/A                                             |
| `CF_SQL_TIME`          | `TIME`           | `TIME`                              | N/A                       | `time`                                          |
| `CF_SQL_TIMESTAMP`     | `TIMESTAMP`      | `TIMESTAMP`                         | `TIMESTAMP`, `DATE`[^4]   | `datetime`, `datetime2`, `smalldatetime`[^13]   |
| `CF_SQL_TINYINT`       | `TINYINT`        | N/A                                 | `NUMBER(3)`               | `tinyint`                                       |
| `CF_SQL_VARBINARY`     | `VARBINARY`      | `VARBINARY`, `VARCHAR FOR BIT DATA` | `RAW`                     | `varbinary`, `varbinary(MAX)`[^3], `geometry`, `geography`, `udt`[^14] |
| `CF_SQL_VARCHAR`       | `VARCHAR`        | `VARCHAR`                           | `VARCHAR2`                | `varchar`, `varchar(MAX)`[^3]                   |

## Notes

[^1]: Oracle supports named collections (`VARRAY` and nested tables) through JDBC `ARRAY` and user-defined object types through JDBC `STRUCT`. These may require driver-specific handling and are not necessarily supported directly by `cfqueryparam`. See [Oracle JDBC collections][oracle-collections].

[^2]: In SQL Server, `timestamp` is a deprecated synonym for `rowversion`—an automatically generated 8-byte binary counter, not a date/time type.

[^3]: Microsoft's JDBC driver maps SQL Server `varchar(MAX)`, `nvarchar(MAX)`, and `varbinary(MAX)` to `VARCHAR`, `NVARCHAR`, and `VARBINARY`, respectively. Large-object bindings (`CLOB`, `NCLOB`, and `BLOB`) may also be supported. The `LONG*` JDBC types correspond primarily to the deprecated `text`, `ntext`, and `image` types. Prefer `(MAX)` types for new development.

[^4]: Oracle `DATE` stores both date and time, with precision to the second. Use `CF_SQL_TIMESTAMP` when the time component must be preserved.

[^5]: The `scale` attribute applies to `CF_SQL_DECIMAL` and `CF_SQL_NUMERIC` and defaults to `0` in Adobe ColdFusion. Omitting it can cause fractional digits to be rounded or truncated. Specify the intended scale explicitly. See [cfqueryparam][docs].

[^6]: Db2 supports user-defined distinct types through `CREATE DISTINCT TYPE`. JDBC applications generally bind values using the underlying built-in SQL type. See [Db2 distinct types in JDBC applications][db2-distinct].

[^7]: SQL Server `float` defaults to `float(53)`, which maps to JDBC `DOUBLE`. `float(1)` through `float(24)` use single precision, equivalent to `real`; `float(25)` through `float(53)` use double precision. Avoid approximate numeric types when exact precision is required.

[^8]: `CF_SQL_IDSTAMP` is a legacy ColdFusion type mapped to JDBC `CHAR`, not a standard JDBC type. Prefer `CF_SQL_CHAR` for new code where appropriate.

[^9]: Adobe ColdFusion documents `CF_SQL_MONEY` and `CF_SQL_MONEY4` as mapping to JDBC `DOUBLE`, which can introduce floating-point rounding errors. Prefer `CF_SQL_DECIMAL` with `scale="4"` to preserve the full fractional precision of SQL Server `money` and `smallmoney` columns. See [money and smallmoney][mssql-money].

[^10]: Prefer `CF_SQL_NCHAR`, `CF_SQL_NVARCHAR`, and `CF_SQL_NCLOB` for national character columns rather than relying on implicit character-set conversions. Unicode handling depends on the database, JDBC driver, and connection settings.

[^11]: To bind a SQL `NULL` value with `cfqueryparam`, specify `null="true"` and the appropriate `cfsqltype` for the target column rather than relying on `CF_SQL_NULL`.

[^12]: `CF_SQL_REFCURSOR` is a legacy ColdFusion type associated with stored procedures. Older Adobe documentation maps it to JDBC `REF`, which is distinct from `REF_CURSOR`, introduced in JDBC 4.2. Adobe documents using `cfprocresult` for Oracle reference cursors with supported drivers. See [cfprocresult][cfprocresult].

[^13]: ColdFusion has no dedicated `CF_SQL_*` constant for SQL Server `datetimeoffset`. Microsoft's JDBC driver maps it to the driver-specific `microsoft.sql.Types.DATETIMEOFFSET`, rather than the standard JDBC `TIMESTAMP_WITH_TIMEZONE` type.

[^14]: Microsoft's JDBC driver lists `geometry`, `geography`, and user-defined types (`udt`) as mapping to `VARBINARY`. Binding these values may require driver-specific serialization or database conversion functions.

## See also

- [Adobe ColdFusion: cfqueryparam][docs]
- [Adobe ColdFusion: cfprocparam][cfprocparam]
- [Adobe ColdFusion: cfprocresult][cfprocresult]
- [CFDocs: cfqueryparam][cfdocs]
- [CF_SQL_ is optional in cfqueryparam cfsqltype][optional-prefix] (ColdFusion 11+ / Lucee 4.5+)
- [Java JDBC SQL type constants][jdbc-types]
- [IBM Db2 JDBC data type mappings][db2-jdbc]
- [Oracle JDBC reference information][oracle-jdbc]
- [SQL Server JDBC data type mappings][mssql-jdbc]

[docs]: https://guides.adobe.com/content/coldfusion-docs/en/docs/cfml-reference/__references__/cfqueryparam.html
[cfprocparam]: https://guides.adobe.com/content/coldfusion-docs/en/docs/cfml-reference/__references__/cfprocparam.html
[cfprocresult]: https://guides.adobe.com/content/coldfusion-docs/en/docs/cfml-reference/__references__/cfprocresult.html
[cfdocs]: https://cfdocs.org/cfqueryparam
[optional-prefix]: https://www.petefreitag.com/blog/cfsql-optional-cfqueryparam/
[jdbc-types]: https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/Types.html
[db2-jdbc]: https://www.ibm.com/docs/en/db2/11.1.0?topic=jsri-data-types-that-map-database-data-types-in-java-applications
[db2-distinct]: https://www.ibm.com/docs/en/db2/11.1.0?topic=sql-distinct-types-in-jdbc-applications
[oracle-jdbc]: https://docs.oracle.com/en/database/oracle/oracle-database/19/jjdbc/JDBC-reference-information.html
[oracle-collections]: https://docs.oracle.com/en/database/oracle/oracle-database/19/jjdbc/Oracle-collections.html
[mssql-jdbc]: https://learn.microsoft.com/en-us/sql/connect/jdbc/using-basic-data-types
[mssql-money]: https://learn.microsoft.com/en-us/sql/t-sql/data-types/money-and-smallmoney-transact-sql
