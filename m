From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 157 -> 158
Date: Sat, 26 May 2018 20:33:50 +0000
Message-ID: <41112.c392286501@nixpkgs.nixlore.dev>
In-Reply-To: <41112@nixpkgs.nixlore.dev>
References: <41112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41112#issuecomment-392286501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41112&attempt_id=0e8b3207-4185-4037-bf6c-934636888fa2)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/page-error-post-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/page-error-pre-sync-soft-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158...
moving /nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/sbin/* to /nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158/bin
/nix/store/1fqizqnwbm6d0m3bfhf07ifi974lf462-mcelog-158
```
