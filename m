From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: patch broken go version check
Date: Fri, 23 Feb 2018 23:53:09 +0000
Message-ID: <35425.c368172914@nixpkgs.nixlore.dev>
In-Reply-To: <35425@nixpkgs.nixlore.dev>
References: <35425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35425#issuecomment-368172914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35425&attempt_id=d3314f45-d7f2-4f78-91f6-02e115f653b2)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/x6v27bk6apj7piil6jrrn8pf81gd5irs-kubernetes-1.9.1-man
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/x6v27bk6apj7piil6jrrn8pf81gd5irs-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/bvrm0pymqyy4s5n4rdj3azmpjyn6wimz-kubernetes-1.9.1-pause
shrinking /nix/store/bvrm0pymqyy4s5n4rdj3azmpjyn6wimz-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvrm0pymqyy4s5n4rdj3azmpjyn6wimz-kubernetes-1.9.1-pause/bin 
patching script interpreter paths in /nix/store/bvrm0pymqyy4s5n4rdj3azmpjyn6wimz-kubernetes-1.9.1-pause
checking for references to /tmp/nix-build-kubernetes-1.9.1.drv-0 in /nix/store/bvrm0pymqyy4s5n4rdj3azmpjyn6wimz-kubernetes-1.9.1-pause...
/nix/store/p5ycisrni3c0vwp0jaj0dwnn5c3jjg52-kubernetes-1.9.1
```
