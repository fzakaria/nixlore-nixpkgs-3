From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: use python3
Date: Fri, 03 Aug 2018 16:11:19 +0000
Message-ID: <44410.c410301764@nixpkgs.nixlore.dev>
In-Reply-To: <44410@nixpkgs.nixlore.dev>
References: <44410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44410#issuecomment-410301764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44410&attempt_id=6bb07002-1701-4a27-be50-f07366324f09)

Attempted: afflib

Partial log (click to expand)
```
shrinking /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/bin/affdiskprint
shrinking /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/bin/affverify
shrinking /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/bin/affxml
shrinking /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/bin/affcopy
shrinking /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/lib/libafflib.so.0.0.0
gzipping man pages under /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/lib  /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16/bin
patching script interpreter paths in /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16
checking for references to /build in /nix/store/j25gp17gckmkq5lfiqjavvvmaz9sqg22-afflib-3.7.16...
```
