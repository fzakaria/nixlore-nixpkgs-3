From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.0 -> 1.27.1, atom-beta: 1.24.0-beta3 -> 1.28.0-beta1
Date: Tue, 22 May 2018 07:54:25 +0000
Message-ID: <40886.c390897305@nixpkgs.nixlore.dev>
In-Reply-To: <40886@nixpkgs.nixlore.dev>
References: <40886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40886#issuecomment-390897305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40886&attempt_id=c70ca7ed-7d72-40b0-bb18-597c5f8a3151)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1...
cannot find section .dynamic
file /nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/ayvsqrca7zscxvcw2apl60l5zi4v38na-atom-1.27.1
/nix/store/6s4nhhgsrw97gr48673x80zywscxvqax-atom-beta-1.28.0-beta1
```
