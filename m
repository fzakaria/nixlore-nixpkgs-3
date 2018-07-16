From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.2_=E2=86=92_0.12.3_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Mon, 16 Jul 2018 08:51:35 +0000
Message-ID: <43569.c405183639@nixpkgs.nixlore.dev>
In-Reply-To: <43569@nixpkgs.nixlore.dev>
References: <43569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43569#issuecomment-405183639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43569&attempt_id=19d93d47-becf-42f8-a2cf-f8184c70a295)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3
shrinking /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/lib/geary/web-extensions/libgeary-web-process.so
shrinking /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/bin/.geary-wrapped
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/lib  /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/bin
patching script interpreter paths in /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3
/nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3...
/nix/store/lq7ngpfjnpl962sk0qpj26pn7az0ycpz-geary-0.12.3
```
