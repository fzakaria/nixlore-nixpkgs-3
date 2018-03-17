From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge swi-prolog 7.4.2 -> 7.6.4 plus enable JPL feature
Date: Sat, 17 Mar 2018 17:06:26 +0000
Message-ID: <36956.c373936254@nixpkgs.nixlore.dev>
In-Reply-To: <36956@nixpkgs.nixlore.dev>
References: <36956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36956#issuecomment-373936254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36956&attempt_id=7de5afff-e211-41c3-a66a-90a550f900a2)

Attempted: swiProlog

Partial log (click to expand)
```
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Versions/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Test/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/FamilyMT/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Zahed/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Time/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Family/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Exceptions2/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4/lib/swipl-7.6.4/customize/edit: interpreter directive changed from "/bin/sh -f" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh -f"
checking for references to /build in /nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4...
/nix/store/kb8kx3hdcxyzmhf1537sy0naa9fmsy3b-swi-prolog-7.6.4
```
