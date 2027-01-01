# Mini Office Server

## Student Information
- Name: Syed Munsif
- Registration Number: 2312347
- Section: D
- N: 347

## Project Overview
A mini office server that sets up users, groups, private folders, and backups.

## Scripts

### setup.sh
Creates 2 groups, 4 users with home folders, and 3 private folders.

Command:
sudo ./setup.sh 347

### backup.sh
Compresses and saves the complete "/srv/sales347" folder in "/srv/backups" with the team name and the current date.

Command:
sudo ./backup.sh sales347

## Cron Jobs

The following jobs run every night at 2:30 AM:

30 2 * * * /home/syed/csc4726-final-2312347/backup.sh sales347

30 2 * * * /home/syed/csc4726-final-2312347/backup.sh hr347

## Real-World Improvements

I would keep backups on a separate storage device rather than the same disk and would follow the 3-2-1 rule.
The backups would be tested regularly to ensure if the files can actually be restored.
