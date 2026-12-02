select * from "Appointments";

-- Question 1: What are the overall appointment KPIs, including total bookings, total no-shows, and the overall no-show rate?

select count(*) as Total_appointments,
		sum("No_show") as Total_No_shows,
		round(avg("No_show")*100,2) as No_show_percentage
from "Appointments";


--Question 2: How does the no-show rate vary across different waiting time groups (Waiting_Group)?

select  "Waiting_Group",
		Count(*) as Total_appointments,
		sum("No_show") as Total_no_shows,
		round(avg("No_show")*100,2) as NO_show_percentage
from "Appointments"
group by "Waiting_Group"
Order by NO_show_percentage desc;



--Question 3: Which are the top 10 high-risk neighbourhoods with the highest no-show rates (having at least 500 total appointments)?

select "Neighbourhood",
		count(*) as Total_appointments,
		sum("No_show") as Total_no_show,
		round(avg("No_show")*100,2) as No_show_percentage
from "Appointments"
group by "Neighbourhood"
having count(*) >=500
order by No_show_percentage desc
limit 10;


--Question 4: Who are the top repeat no-show patients (with 3 or more appointments), and how are they ranked by risk?

With patient_summary as (
	select "PatientId",
	count(*) as Total_appointments,
	sum("No_show") as Total_no_show,
	round(avg("No_show") * 100 , 2) as  No_show_Percentage
from "Appointments"
group by "PatientId"
Having count(*) >=3
)
select "PatientId",
Total_appointments,
Total_no_show,
Dense_rank() over( order by Total_no_show desc,No_show_Percentage desc ) as risk_rank
from patient_summary
where Total_no_show >=2
order by risk_rank asc, Total_appointments desc
limit 10;

--Question 5: How effective are SMS reminders (SMS_received) at reducing no-show rates across each waiting time group

select "Waiting_Group",
	case
		when "SMS_received"=1 then 'SMS_Sent'
		else 'No SMS'
	end as sms_status,
	count(*) as Total_appointments,
	sum("No_show") as Total_no_shows,
	round(avg("No_show")*100,2) as No_show_percentage
from "Appointments"
group by "Waiting_Group","SMS_received"
order by "Waiting_Group",sms_status;

--Question 6: Which combinations of appointment day of the week (Appointment_DayOfWeek) and age group (Age_Group) experience the highest no-show rates?

select "Appointment_DayofWeek",
		"Age_Group",
		count(*) as Total_appointmets,
		sum("No_show") as Total_no_shows,
		round(avg("No_show")*100,2) as No_show_percentage
from "Appointments"
group by "Appointment_DayofWeek","Age_Group"
order by No_show_percentage desc;
	