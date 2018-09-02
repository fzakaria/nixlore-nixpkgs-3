From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[18.03]_gnome3.geary:_0.12.3_=E2=86=92_0.12.4_(?= =?utf-8?q?cherry-picked_from_master)?=
Date: Sun, 02 Sep 2018 09:54:21 +0000
Message-ID: <45938.c417918074@nixpkgs.nixlore.dev>
In-Reply-To: <45938@nixpkgs.nixlore.dev>
References: <45938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45938#issuecomment-417918074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45938&attempt_id=b8f11f1b-bc66-4098-9d71-279507259a8f)

Attempted: gnome3.geary

Partial log (click to expand)
```
Wrapping program /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/bin/geary-attach
shrinking RPATHs of ELF executables and libraries in /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4
shrinking /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/lib/geary/web-extensions/libgeary-web-process.so
shrinking /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/bin/.geary-wrapped
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/lib  /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/bin
patching script interpreter paths in /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4
/nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4/bin/.geary-attach-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4...
/nix/store/sk723snbjf9bj8vwb4v5kp41f4bxqaan-geary-0.12.4
```
