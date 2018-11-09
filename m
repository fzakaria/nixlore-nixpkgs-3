From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.1 -> 1.12.2
Date: Fri, 09 Nov 2018 21:58:02 +0000
Message-ID: <50071.c437507837@nixpkgs.nixlore.dev>
In-Reply-To: <50071@nixpkgs.nixlore.dev>
References: <50071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50071#issuecomment-437507837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50071&attempt_id=650a622b-a443-4bee-8009-9a5f410a94b9)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpppg3gls7ijdr2040k6mq7pcz9x4li4-kubernetes-1.12.2/bin
patching script interpreter paths in /nix/store/hpppg3gls7ijdr2040k6mq7pcz9x4li4-kubernetes-1.12.2
gzipping man pages under /nix/store/mdkvpygv78lhq8cidj1qd3mifb6sci7c-kubernetes-1.12.2-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mdkvpygv78lhq8cidj1qd3mifb6sci7c-kubernetes-1.12.2-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6i4979297bzilcn1msi8skfzdvbk7njc-kubernetes-1.12.2-pause/bin
patching script interpreter paths in /nix/store/6i4979297bzilcn1msi8skfzdvbk7njc-kubernetes-1.12.2-pause
/nix/store/hpppg3gls7ijdr2040k6mq7pcz9x4li4-kubernetes-1.12.2
```
