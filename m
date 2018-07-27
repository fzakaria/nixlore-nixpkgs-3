From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnix: Fix build
Date: Fri, 27 Jul 2018 21:12:32 +0000
Message-ID: <44162.c408540044@nixpkgs.nixlore.dev>
In-Reply-To: <44162@nixpkgs.nixlore.dev>
References: <44162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44162#issuecomment-408540044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44162&attempt_id=27178960-7cc5-4731-9ca7-67a32ffdfe97)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7smyjp4fi4yxk1r2spcs8i3dv9l6fms-hnix-0.5.2/lib  /nix/store/i7smyjp4fi4yxk1r2spcs8i3dv9l6fms-hnix-0.5.2/bin
patching script interpreter paths in /nix/store/i7smyjp4fi4yxk1r2spcs8i3dv9l6fms-hnix-0.5.2
checking for references to /build in /nix/store/i7smyjp4fi4yxk1r2spcs8i3dv9l6fms-hnix-0.5.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/xbb4qz8pj384mh75zxfj5zy4drmbw3vv-hnix-0.5.2-doc
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xbb4qz8pj384mh75zxfj5zy4drmbw3vv-hnix-0.5.2-doc
checking for references to /build in /nix/store/xbb4qz8pj384mh75zxfj5zy4drmbw3vv-hnix-0.5.2-doc...
/nix/store/i7smyjp4fi4yxk1r2spcs8i3dv9l6fms-hnix-0.5.2
```
