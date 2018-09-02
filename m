From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.3_=E2=86=92_0.12.4_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Sun, 02 Sep 2018 09:50:37 +0000
Message-ID: <45938.c417917915@nixpkgs.nixlore.dev>
In-Reply-To: <45938@nixpkgs.nixlore.dev>
References: <45938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45938#issuecomment-417917915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45938&attempt_id=30ead403-7976-4958-85a5-f6c033f0f5af)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/bin/geary
Wrapping program /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4
shrinking /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/bin/.geary-wrapped
shrinking /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/lib/geary/web-extensions/libgeary-web-process.so
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/lib  /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/bin
patching script interpreter paths in /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4
/nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/a3bmijb5739kxz188ny6zp8h0p8g0dan-geary-0.12.4...
```
