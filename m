From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.64.0 -> 0.65.0
Date: Sat, 19 May 2018 19:53:17 +0000
Message-ID: <40786.c390428562@nixpkgs.nixlore.dev>
In-Reply-To: <40786@nixpkgs.nixlore.dev>
References: <40786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40786#issuecomment-390428562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40786&attempt_id=0645bb7d-ced3-4228-a31a-79edea5605e3)

Attempted: poppler, cups-filters

Partial log (click to expand)
```
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.rastertopclm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.textbrftoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.texttobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.texttops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3...
moving /nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/sbin/* to /nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3/bin
/nix/store/aa46ivs7xk1yzb10cnx5ib5gn3dr2bhr-poppler-glib-0.65.0
/nix/store/zbbr7d89q6n5nr2c3c5hlc04ismpylny-cups-filters-1.20.3
```
