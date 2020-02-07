From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Fri, 07 Feb 2020 15:03:21 +0000
Message-ID: <79258.c583438611@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-583438611
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, thx
```
x86_64:/ $ ip route show table 0
default via 192.168.250.1 dev eth0  table eth0  proto static 
192.168.250.0/24 dev eth0  table eth0  proto static  scope link 
192.168.250.0/24 dev eth0  proto kernel  scope link  src 192.168.250.2 
broadcast 127.0.0.0 dev lo  table local  proto kernel  scope link  src 127.0.0.1 
local 127.0.0.0/8 dev lo  table local  proto kernel  scope host  src 127.0.0.1 
local 127.0.0.1 dev lo  table local  proto kernel  scope host  src 127.0.0.1 
broadcast 127.255.255.255 dev lo  table local  proto kernel  scope link  src 127.0.0.1 
broadcast 192.168.250.0 dev eth0  table local  proto kernel  scope link  src 192.168.250.2 
local 192.168.250.2 dev eth0  table local  proto kernel  scope host  src 192.168.250.2 
broadcast 192.168.250.255 dev eth0  table local  proto kernel  scope link  src 192.168.250.2 
fe80::/64 as to ::7400:0:1800:200:197c:3d5e dev eth0  proto kernel  metric 256 
local ::1 as to ::7400:0:1800:200:197c:3d5e dev lo  table local  proto kernel  metric 0 
local fe80::d4e6:63ff:fe9c:d2d7 as to ::7400:0:1800:200:197c:3d5e dev eth0  table local  proto kernel  metric 0 
ff00::/8 as to ::3c00:0:1800:200:197c:3d5e dev eth0  table local  metric 256 
```

So i don't understand why it's not working, i don't know how to debug this
