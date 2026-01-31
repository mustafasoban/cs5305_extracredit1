USE cs5305_ec1;
GO

SELECT
    p.partition_number,
    p.rows,
    fg.name AS filegroup_name
FROM sys.partitions p
JOIN sys.indexes i
    ON i.object_id = p.object_id
   AND i.index_id  = p.index_id
JOIN sys.destination_data_spaces dds
    ON dds.partition_scheme_id = i.data_space_id
   AND dds.destination_id      = p.partition_number
JOIN sys.filegroups fg
    ON fg.data_space_id = dds.data_space_id
WHERE p.object_id = OBJECT_ID('dbo.Flights')
  AND i.index_id IN (0, 1)
ORDER BY p.partition_number;
GO

SELECT
    p.partition_number,
    p.rows,
    fg.name AS filegroup_name
FROM sys.partitions p
JOIN sys.indexes i
    ON i.object_id = p.object_id
   AND i.index_id  = p.index_id
JOIN sys.destination_data_spaces dds
    ON dds.partition_scheme_id = i.data_space_id
   AND dds.destination_id      = p.partition_number
JOIN sys.filegroups fg
    ON fg.data_space_id = dds.data_space_id
WHERE p.object_id = OBJECT_ID('dbo.Bookings')
  AND i.index_id IN (0, 1)
ORDER BY p.partition_number;
GO
