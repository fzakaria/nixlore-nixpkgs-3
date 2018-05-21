From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.0 -> 1.27.1, atom-beta: 1.24.0-beta3 -> 1.28.0-beta1
Date: Mon, 21 May 2018 19:06:26 +0000
Message-ID: <40886.c390751603@nixpkgs.nixlore.dev>
In-Reply-To: <40886@nixpkgs.nixlore.dev>
References: <40886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40886#issuecomment-390751603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40886&attempt_id=912002e8-488e-4e25-afdd-1cadf2ea79a3)

Attempted: atom

Partial log (click to expand)
```
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/apm/node_modules/keytar/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1...
cannot find section .dynamic
file /nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/s9m9j0kjvq3jscx5mzjhn8d59h2g7q1v-atom-1.27.1
```
