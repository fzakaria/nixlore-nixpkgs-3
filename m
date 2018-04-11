From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.30 -> 2.1.32
Date: Wed, 11 Apr 2018 09:52:31 +0000
Message-ID: <38746.c380395172@nixpkgs.nixlore.dev>
In-Reply-To: <38746@nixpkgs.nixlore.dev>
References: <38746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38746#issuecomment-380395172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38746&attempt_id=21ee7fe0-4028-4167-af89-89154bd0326c)

Attempted: burp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/bin  /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/sbin
patching script interpreter paths in /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-burp-2.1.32.drv-0 in /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32...
moving /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/sbin/* to /nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32/bin
/nix/store/byii5dn5c62s50mg7gz2vjiqhgwa4wlb-burp-2.1.32
```
