From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 14:43:48 +0000
Message-ID: <36893.c373046219@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373046219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36893&attempt_id=e75c258d-b101-4690-ba47-cec106c73a7c)

Attempted: atk

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/s7yhy3ndfj1hmx2hf8xkbi9gkdrcsh7b-atk-2.28.1/share': Directory not empty
Moving /nix/store/s7yhy3ndfj1hmx2hf8xkbi9gkdrcsh7b-atk-2.28.1/lib/pkgconfig to /nix/store/g3vh5ypn0r4pzmbnypsayr6nzviwcxqd-atk-2.28.1-dev/lib/pkgconfig
rmdir: failed to remove '/nix/store/s7yhy3ndfj1hmx2hf8xkbi9gkdrcsh7b-atk-2.28.1/lib': Directory not empty
Patching '/nix/store/g3vh5ypn0r4pzmbnypsayr6nzviwcxqd-atk-2.28.1-dev/lib/pkgconfig/atk.pc' includedir to output /nix/store/g3vh5ypn0r4pzmbnypsayr6nzviwcxqd-atk-2.28.1-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7yhy3ndfj1hmx2hf8xkbi9gkdrcsh7b-atk-2.28.1/lib
patching script interpreter paths in /nix/store/s7yhy3ndfj1hmx2hf8xkbi9gkdrcsh7b-atk-2.28.1
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g3vh5ypn0r4pzmbnypsayr6nzviwcxqd-atk-2.28.1-dev/lib
patching script interpreter paths in /nix/store/g3vh5ypn0r4pzmbnypsayr6nzviwcxqd-atk-2.28.1-dev
```
