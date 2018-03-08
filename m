From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.2 -> 2.2.3
Date: Thu, 08 Mar 2018 15:15:28 +0000
Message-ID: <36508.c371517202@nixpkgs.nixlore.dev>
In-Reply-To: <36508@nixpkgs.nixlore.dev>
References: <36508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36508#issuecomment-371517202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36508&attempt_id=9244af0d-9542-4d73-8f43-34d192293af1)

Partial log (click to expand)
```
/private/tmp/nix-build-discount-2.2.3.drv-0/discount-2.2.3/config.md /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/include
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -s -m 755 markdown /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/bin
./librarian.sh install libmarkdown VERSION /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/lib
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/include
#/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/lib  /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3/bin
patching script interpreter paths in /nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3
/nix/store/v4x8pzxj46hjh56mixaxivrpai5hwf61-discount-2.2.3
```
