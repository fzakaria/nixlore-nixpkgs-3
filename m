From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeradius: 3.0.16 -> 3.0.17
Date: Fri, 20 Apr 2018 14:19:09 +0000
Message-ID: <39249.c383111088@nixpkgs.nixlore.dev>
In-Reply-To: <39249@nixpkgs.nixlore.dev>
References: <39249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39249#issuecomment-383111088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39249&attempt_id=fc940bc4-471a-46ed-be76-4acc1008af3b)

Attempted: freeradius

Partial log (click to expand)
```
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/bin/radlast: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/bin/radtest: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/bin/radzap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/bin/radsqlrelay: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/sbin/rc.radiusd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/sbin/raddebug: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/etc/raddb/certs/bootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17...
moving /nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/sbin/* to /nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17/bin
/nix/store/cv4f8ca7dr9ikxqa5f44rkhhr9rajvyy-freeradius-3.0.17
```
