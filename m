From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwm-ng: fix build error with gcc7
Date: Sat, 24 Feb 2018 08:56:10 +0000
Message-ID: <35431.c368212854@nixpkgs.nixlore.dev>
In-Reply-To: <35431@nixpkgs.nixlore.dev>
References: <35431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35431#issuecomment-368212854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35431&attempt_id=8563ba97-35bc-4fac-9459-957f0a619871)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-bwm-ng-0.6.1.drv-0/bwm-ng-0.6.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1
shrinking /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1/bin/bwm-ng
gzipping man pages under /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1/bin 
patching script interpreter paths in /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1
checking for references to /tmp/nix-build-bwm-ng-0.6.1.drv-0 in /nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1...
/nix/store/mp9yy8288h70bsv10h4jy6px9sc78730-bwm-ng-0.6.1
```
