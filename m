From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 15:13:51 +0000
Message-ID: <36653.c371840567@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371840567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=4f0e96e4-bfcc-4c28-ab3b-7653d7be5d23)

Partial log (click to expand)
```
/nix/store/a4yr3jxs0053rf1wa55nxnj960c43ki9-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/7vliclns8hdpwshb0m2rhg2njhn75a5v-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/a4yr3jxs0053rf1wa55nxnj960c43ki9-p11-kit-0.23.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev
shrinking /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev/bin/trust
shrinking /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev/bin/p11-kit
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev/lib  /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev/bin
patching script interpreter paths in /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev
checking for references to /build in /nix/store/4bs6q1031r8il3s7mybvz8c5b9i1rwl9-p11-kit-0.23.10-dev...
/nix/store/a4yr3jxs0053rf1wa55nxnj960c43ki9-p11-kit-0.23.10
```
