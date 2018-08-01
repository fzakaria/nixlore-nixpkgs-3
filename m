From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 20:09:22 +0000
Message-ID: <44308.c409705435@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409705435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=1a27a460-6eb5-4dd5-bb3d-f56da63ee36d)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip, polkit

Partial log (click to expand)
```
checking for references to /build in /nix/store/89v35r756zkqfbamyfkwanr1kghi1pa1-polkit-0.113-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113
shrinking /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113/lib/libpolkit-gobject-1.so.0.0.0
shrinking /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113/lib/libpolkit-agent-1.so.0.0.0
shrinking /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113/lib/polkit-1/polkitd
shrinking /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113/lib/polkit-1/polkit-agent-helper-1
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113/lib
patching script interpreter paths in /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113
checking for references to /build in /nix/store/xy45hgf18jkj0m6ysrfwqz0hswvfah6y-polkit-0.113...
```
