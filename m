From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.5.3 -> 1.6.1
Date: Tue, 24 Apr 2018 10:03:22 +0000
Message-ID: <39401.c383876528@nixpkgs.nixlore.dev>
In-Reply-To: <39401@nixpkgs.nixlore.dev>
References: <39401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39401#issuecomment-383876528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39401&attempt_id=c45ac7b9-94a6-4cc7-8bb3-62f8993c53e7)

Attempted: telegraf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/pill98qiwl4vcj6iambk47kqjrwmrfkn-telegraf-1.6.1-bin/bin
patching script interpreter paths in /nix/store/pill98qiwl4vcj6iambk47kqjrwmrfkn-telegraf-1.6.1-bin
checking for references to /build in /nix/store/pill98qiwl4vcj6iambk47kqjrwmrfkn-telegraf-1.6.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/yz1hyycszry24cas0p2rk9x2hryf6j7s-telegraf-1.6.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yz1hyycszry24cas0p2rk9x2hryf6j7s-telegraf-1.6.1
/nix/store/yz1hyycszry24cas0p2rk9x2hryf6j7s-telegraf-1.6.1/share/go/src/github.com/influxdata/telegraf/scripts/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz1hyycszry24cas0p2rk9x2hryf6j7s-telegraf-1.6.1/share/go/src/github.com/influxdata/telegraf/scripts/init.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yz1hyycszry24cas0p2rk9x2hryf6j7s-telegraf-1.6.1...
/nix/store/pill98qiwl4vcj6iambk47kqjrwmrfkn-telegraf-1.6.1-bin
```
