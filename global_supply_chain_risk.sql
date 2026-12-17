create database global_supply_chain_risk;

# verify the records
select*from global_supply_chain;

#total shipment
select count(*) as Total_Shipment 
from global_supply_chain;

#overall disruption rate
select 
	count(*) as Total_Shipments,
    sum(Disruption_Occurred) as Disrupted_Shipments,
    round(
        sum(Disruption_Occurred)*100.0 / count(*),2) as Disruption_Percentage
from global_supply_chain;

#disruption rate by transport mode
select 
	Transport_Mode,
    count(*) as Total_Shipment,
    sum(Disruption_Occurred) as Disrupted_Shipments,
    round(
       avg(Disruption_Occurred)*100,2) as Disruption_Rate
from global_supply_chain
group by Transport_Mode
order by Disruption_Rate desc;

#highest-risk routes
select
     Route,
     count(*) as Total_Shipments,
     sum(Disruption_Occurred) as Disrupted_Shipments,
     round(
        avg(Disruption_Occurred)*100,2) as Disruption_Rate
from 
global_supply_chain
group by Route
having count(*)>=10
order by Disruption_Rate desc;

#product category analysis
select 
	Product_Category,
    count(*) as Total_Shipments,
    round(
        avg(Disruption_Occurred)*100,2) as Disruption_Rate,
	round(
		avg(Lead_Time_Days),2) as Avg_Lead_Time
from global_supply_chain
group by Product_Category
order by Disruption_Rate desc;

#weather impact
select 
     Weather_Condition,
     count(*) as Total_Shipments,
     round(
		avg(Disruption_Occurred)*100,2) as Disruption_Rate
from global_supply_chain
group by Weather_Condition
order by Disruption_Rate desc;

#geopolitical risk analysis
select
   Risk_Level,
   count(*) as Total_Shipments,
   round(avg(Disruption_Occurred)*100,2) as Disruption_Rate
from global_supply_chain
group by Risk_Level
order by Disruption_Rate desc;

#carrier reliablity
select 
   case
      when Carrier_Reliability_Score<0.60
         then "Low Reliability"
	  when Carrier_Reliability_Score<0.80
         then "Medium Reliability"
      else "High Reliability"
   end as Carrier_Level,
  count(*) as Total_Shipments,
  round(avg(Lead_Time_Days),2) as Avg_Lead_Time,
  round(avg(Disruption_Occurred)*100,2) as Disruption_Rate
from global_supply_chain
group by Carrier_Level;

#average lead time by transport mode
select 
	Transport_Mode,
    round(avg(Lead_Time_Days),2) as Avg_Lead_Time
from global_supply_chain
group by Transport_mode
order by Avg_Lead_Time desc;

#monthly disruption trend
select 
	date_format(Date,"%Y-%m") as Shipment_month,
    count(*) as Total_Shipments,
    sum(DIsruption_Occurred) as Disrupted_Shipments,
    round(avg(Disruption_Occurred)*100,2) as Disruption_Rate
from global_supply_chain
group by Shipment_Month
order by Disruption_Rate desc;