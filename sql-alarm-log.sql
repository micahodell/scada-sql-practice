/* Practice Setup */
1. WHERE: machine and alarm where temperature is over 100 and status is Active.
2. ORDER BY: all columns, lowest temperature first.
3. GROUP BY: count the rows for each alarm.
4. JOIN: show each machine, its area and its status.
5. INSERT: add Mixer3, Jam, 90, Active.
6. UPDATE: set Mixer1's status to Cleared.

-- ===== My Attempt =====
-- SELECT * FROM alarm_log
WHERE status = 'Active' AND temperature > 100;

SELECT * FROM alarm_log ORDER BY temperature ASC;

SELECT status, COUNT(*) FROM alarm_log GROUP BY alarm;

CREATE TABLE machines (machine TEXT, area TEXT);
INSERT INTO machines VALUES
('Oven1','Baking'), ('Oven2','Baking'), ('Mixer1','Prep'),
('Mixer2','Prep'), ('Conveyor1','Packaging');

INSERT INTO alarm_log (machine, alarm, temperature, status)
VALUES ('Mixer3', 'Jam', 90, 'Active');

UPDATE alarm_log SET status = 'Cleared' WHERE id = 5;

-- ===== Corrected =====
--

SELECT machine, alarm
FROM alarm_log
WHERE status = 'Active' AND temperature > 100;

SELECT alarm, COUNT(*)
FROM alarm_log
GROUP BY alarm;

SELECT alarm_log.machine, machines.area, alarm_log.status
FROM alarm_log
JOIN machines
  ON alarm_log.machine = machines.machine;
