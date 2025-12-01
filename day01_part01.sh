#!/bin/bash
awk 'BEGIN{p=50}{v=substr($0,2);p=(p+(($1~/L/)?-v:v))%100;if(p<0)p+=100;if(p==0)++c}END{print c}' input20250101.txt
awk 'BEGIN{p=50}{d=substr($0,1,1);v=substr($0,2)+0;for(i=0;i<v;i++){p=(p+((d=="R")?1:99))%100;if(p==0)c++}}END{print c}' input20250101.txt
