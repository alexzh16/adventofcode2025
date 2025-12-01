#!/bin/bash
sed -e 's/^R/+/' -e 's/^L/-/' input20250101.txt | awk 'BEGIN{p=50}{v=$0+0;p=(p+v)%100;if(p<0)p+=100;if(p==0)c++}END{print c}'
sed 's/^R/1 /; s/^L/-1 /' input20250101.txt | awk 'BEGIN{p=50}{for(i=0;i<$2;i++){p=(p+($1>0?1:99))%100; if(p==0)c++}}END{print c}'
