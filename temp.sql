USE cs5305_ec1;
GO

SELECT
  FlightID,
  FlightDate,
  FlightNumber,
  Origin,
  Destination,
  $PARTITION.pf_FlightsDate(FlightDate) AS PartitionNumber
FROM dbo.Flights
ORDER BY PartitionNumber, FlightDate, FlightID;
GO

SELECT
  BookingID,
  BookingDate,
  BookingName,
  PricePaid,
  $PARTITION.pf_BookingsDate(BookingDate) AS PartitionNumber
FROM dbo.Bookings
ORDER BY PartitionNumber, BookingDate, BookingID;
GO
