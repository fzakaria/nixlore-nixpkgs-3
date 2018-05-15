From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 1.26.1 -> 1.27.0
Date: Tue, 15 May 2018 18:47:35 +0000
Message-ID: <40563.c389273231@nixpkgs.nixlore.dev>
In-Reply-To: <40563@nixpkgs.nixlore.dev>
References: <40563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40563#issuecomment-389273231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40563&attempt_id=b7cc02a3-7183-42f5-9cc7-4d7736b32185)

Attempted: atom

Partial log (click to expand)
```
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/resources/app/apm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0...
cannot find section .dynamic
file /nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/z6r71mw21rcldzpndz09y4bhxw0mb0w3-atom-1.27.0
```
