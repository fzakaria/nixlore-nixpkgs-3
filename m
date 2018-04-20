From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.25.1 -> 1.26.0
Date: Fri, 20 Apr 2018 19:55:40 +0000
Message-ID: <39279.c383205172@nixpkgs.nixlore.dev>
In-Reply-To: <39279@nixpkgs.nixlore.dev>
References: <39279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39279#issuecomment-383205172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39279&attempt_id=57830f60-bfee-4fb7-840f-e5010927094b)

Attempted: atom

Partial log (click to expand)
```
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/apm/node_modules/keytar/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0...
cannot find section .dynamic
file /nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/pldwhz73v8jy8kf1d91j5fbm3lmnm7mr-atom-1.26.0
```
