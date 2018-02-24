From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwm-ng: fix build error with gcc7
Date: Sat, 24 Feb 2018 08:56:16 +0000
Message-ID: <35431.c368212865@nixpkgs.nixlore.dev>
In-Reply-To: <35431@nixpkgs.nixlore.dev>
References: <35431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35431#issuecomment-368212865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35431&attempt_id=8b147cbf-7a3b-4145-995e-ce869bf68e97)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 bwm-ng.1 '/nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-bwm-ng-0.6.1.drv-0/bwm-ng-0.6.1'
make[1]: Leaving directory '/private/tmp/nix-build-bwm-ng-0.6.1.drv-0/bwm-ng-0.6.1'
post-installation fixup
gzipping man pages under /nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1/bin
patching script interpreter paths in /nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1
/nix/store/zk49clygx81ql322j3chhdd25691zr0w-bwm-ng-0.6.1
```
