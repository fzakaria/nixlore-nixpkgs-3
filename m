From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.0 -> 1.27.1, atom-beta: 1.24.0-beta3 -> 1.28.0-beta1
Date: Mon, 21 May 2018 19:02:43 +0000
Message-ID: <40886.c390750591@nixpkgs.nixlore.dev>
In-Reply-To: <40886@nixpkgs.nixlore.dev>
References: <40886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40886#issuecomment-390750591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40886&attempt_id=24f5cfbc-0870-4094-85de-bbeda43939d2)

Attempted: atom

Partial log (click to expand)
```
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/resources/app/apm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1...
cannot find section .dynamic
file /nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/3flf6ll6i935d1v98wvr36yd9xf5q9wb-atom-1.27.1
```
