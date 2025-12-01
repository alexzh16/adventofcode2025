#!/bin/bash
awk 'BEGIN{p=50}{v=substr($0,2);p=(p+(($1~/L/)?-v:v))%100;if(p<0)p+=100;if(p==0)++c}END{print c}' input20250101.txt
