From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.5 -> 13.0.6
Date: Fri, 07 Sep 2018 00:00:38 +0000
Message-ID: <46236.c419278638@nixpkgs.nixlore.dev>
In-Reply-To: <46236@nixpkgs.nixlore.dev>
References: <46236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46236#issuecomment-419278638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46236&attempt_id=a15de899-149d-4af4-8962-46e5c1a5a9ae)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5zyiml6ii0fyfd3n903g5h32fiq0bigl-nextcloud-13.0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zyiml6ii0fyfd3n903g5h32fiq0bigl-nextcloud-13.0.6/lib
patching script interpreter paths in /nix/store/5zyiml6ii0fyfd3n903g5h32fiq0bigl-nextcloud-13.0.6
checking for references to /build in /nix/store/5zyiml6ii0fyfd3n903g5h32fiq0bigl-nextcloud-13.0.6...
/nix/store/5zyiml6ii0fyfd3n903g5h32fiq0bigl-nextcloud-13.0.6
```
