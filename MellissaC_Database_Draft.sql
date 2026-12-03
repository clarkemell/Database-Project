--Fitness tracker! :)
--Client table
create table clients 
(client_id int auto_increment primary key,
name varchar(50),
phone varchar(50),
email varchar(100),
age int,
height_cm int,
weight_cm int,
goal varchar(50)
);

--Goal table
create table goals
(goal_id int auto_increment primary key,
goal_name varchar(100),
goal_notes varchar(500)
);

--Nutrition table
create table nutrition
(meal_id int auto_increment primary key,
client_id int,
FOREIGN KEY (client_id) REFERENCES clients(client_id),
meal_name varchar(100),
category varchar(100),
date_time datetime,
calorie_intake varchar(100),
carb_grams int,
fats_grams int,
protein_gram int
);

--Routines, names of different set workout routines clients can follow and input in activity log
create table routines
(routine_id int auto_increment primary key,
routine_name varchar(50),
routine_type varchar(100),
difficulty_level varchar(50)
);

--exercieses, names of specific/individule exercieses
create table exercieses
(exercises_id int auto_increment primary key,
exercise_name varchar(50),
exercise_type varchar(100),
muscle_group varchar(100)
);

--Activity Log, logs activity/workout
create table activity_log
(activity_log_id int auto_increment primary key,
client_id int,
FOREIGN KEY (client_id) REFERENCES clients(client_id),
routine_id int,
FOREIGN KEY (routine_id) REFERENCES routines(routine_id),
exercises_id int,
FOREIGN KEY (exercises_id) REFERENCES exercieses(exercises_id),
activity_type varchar(50),
duration_min int,
activity_date datetime,
calories_burned int,
notes varchar(500)
);

--Progress tracker
create table Progress
(progress_id int auto_increment primary key,
client_id int,
FOREIGN KEY (client_id) REFERENCES clients(client_id),
progress_date date,
weight_pounds decimal(4,2),
waist_cm int,
arms_cm int,
legs_cm int,
notes varchar(500)
);

insert into clients (name, phone, email, age, height_cm, weight_cm, goal)
values
('Bob Belcher', '952-123-4567', 'bob.belcher@bobburgers.com', '46', '180', '230', 'Weight Loss'),
('SpongeBob Squarepants', '612-456-7891', 'spongebob@krustykrab.com', '25' , '140', '100', 'Build Muscle'),
('Tina Snow', '763-123-6789', 'tina.snow@theestallion.com', '31', '178', '160', 'Endurance')
;

insert into goals (goal_name, goal_notes)
values
('Build Muscle', 'Increase muscle tone and strength'),
('Weight Loss', 'Decrease body weight, body fat and lean out muscle mass'),
('Endurance', 'Build endurance and increase cardiovascular fitness'),
('Weight Gain', 'Increase body weight, body fat, muscle mass'),
('Maintain Fitness', 'Maintain overall weight, muscle mass, and overall fitness')
;

insert into exercieses (exercise_name, exercise_type, muscle_group)
values
('Cleans', 'Weights', 'Full Body'),
('Back Squats', 'Weights', 'Legs'),
('Push-ups', 'Strength', 'Arms'),
('Crunches', 'Strength', 'Abs')
;

insert into routines (routine_name, routine_type, difficulty_level)
values
('Beast Mode', 'Strength and Conditioning', 'Advanced'),
('GetFitwMell', 'Weightlifting', 'Intermediate'),
('Stretch it Out', 'Stretching', 'Beginner'),
('6x200 Sprints', 'Running', 'Intermediate')
;


insert into nutrition (client_id, meal_name, category, date_time, calorie_intake, carb_grams, fats_grams, protein_gram)
values
--tina
(3, 'grilled chicken strips', 'Lunch', '2026-11-3', 400, 0, 7, 40),
(3, 'hot cheetos', 'Snack', '2026-11-3', 250, 30, 15, 4),
--Sponge 
(2, 'krabby patty', 'Dinner', '2026-11-10', 800, 50, 40, 35),
--Bob 
(1, 'Eggs, sausage and toast', 'Breakfast', '2026-11-29', 600, 40, 40, 30)
;

insert into activity_log (client_id, routine_id, exercises_id, activity_type, duration_min, activity_date, calories_burned, notes)
values
--Tina Snow 
(3, 4, null, 'Running', '30', '2026-11-30', 400, '6x200 sprints, faster than last week!'),
--Bob belcher 
(1, 2, null, 'Weightlifting', 70, '2026-11-22', 300, 'GetFitwMell workout!'),
--SpongeBob
(2, null, 4, 'Strength', 6, '2026-11-20', 100, 'Ab workout')
;

insert into Progress (client_id, progress_date, weight_pounds, waist_cm, arms_cm, legs_cm, notes)
values
--Bob 
(1, '2026-11-30', 225.25, 110, 37, 80, '5 pounds down from 2 weeks ago!'),
--Sponge 
(2, '2026-11-30', 102.1, 50, 12, 20, 'im ready im ready im ready!'),
--Tina 
(3, '2026-12-1', 160, 95, 29, 63, 'New 200 PR time, 36 seconds')
;

--One SELECT with an ORDER BY, sorting your results. order routines table by routine_name
select * from routines
order by routine_name;

--One SELECT with a WHERE clause, filtering for specific data. filter for spongebob
select * from clients
where client_id = 2;

--One SELECT with a JOIN, combining data from at least two tables. nutrition and activity log?
select * from 

