From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: update from 0.1.7 to 0.2.1
Date: Sun, 26 Aug 2018 20:00:35 +0000
Message-ID: <45658.c416066390@nixpkgs.nixlore.dev>
In-Reply-To: <45658@nixpkgs.nixlore.dev>
References: <45658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45658#issuecomment-416066390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45658&attempt_id=1dcb6b93-dae3-4c14-ad1d-105002dbe8fd)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/build/yaml-0.2.1/tests'
make[1]: Leaving directory '/build/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1
shrinking /nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1
checking for references to /build in /nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1...
/nix/store/gybv48lipyi849idrg0f1q0j204rsd9w-libyaml-0.2.1
```
