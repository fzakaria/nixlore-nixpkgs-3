From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: fix build error with ncurses-6.0-abi5-compat
Date: Thu, 08 Mar 2018 18:44:42 +0000
Message-ID: <36544.c371583565@nixpkgs.nixlore.dev>
In-Reply-To: <36544@nixpkgs.nixlore.dev>
References: <36544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36544#issuecomment-371583565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36544&attempt_id=12d69d62-0433-46c6-98e5-d829632fab1b)

Partial log (click to expand)
```
mv //nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6/bin/wyrd.opt //nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6/bin/wyrd
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6
shrinking /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6/bin/wyrd
gzipping man pages under /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6/bin 
patching script interpreter paths in /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6
checking for references to /tmp/nix-build-wyrd-1.4.6.drv-0 in /nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6...
/nix/store/yp0nxx283hm6ch9m38n4mn916s9lb2w9-wyrd-1.4.6
```
