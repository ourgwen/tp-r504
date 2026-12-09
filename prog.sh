#!/bin/bash

# Programmation quotidienne a 02h30

(crontab -l 2>/dev/null; echo "30 2 * * * /home/user/rech.sh") | crontab -

echo "Programmation effectuee !"
