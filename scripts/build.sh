#!/bin/bash

mkdir -p subscriptions
        
flrender -i adblockrules=. templates/adblockrules-dns.template subscriptions/adblockrules-dns.txt
flrender -i adblockrules=. templates/adblockrules-ubo.template subscriptions/adblockrules-ubo.txt

fop -n subscriptions/