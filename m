From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.8 -> 3.0.9
Date: Wed, 11 Apr 2018 04:47:40 +0000
Message-ID: <38720.c380325947@nixpkgs.nixlore.dev>
In-Reply-To: <38720@nixpkgs.nixlore.dev>
References: <38720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38720#issuecomment-380325947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38720&attempt_id=a0945192-23f1-4edf-a1ee-6ebc5e67d01b)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/iconfig: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/ipicmg: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/ifirewall: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/ifwum: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/ihpm: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/iuser: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9...
moving /nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/sbin/* to /nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/bin
moving /nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/lib64/* to /nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9/lib
/nix/store/jjww1ymsbn0vhgz55nbabs64ahmvm1y1-ipmiutil-3.0.9
```
