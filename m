From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zopfli: 1.0.1 -> 1.0.2
Date: Wed, 08 Aug 2018 21:41:27 +0000
Message-ID: <44769.c411561690@nixpkgs.nixlore.dev>
In-Reply-To: <44769@nixpkgs.nixlore.dev>
References: <44769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44769#issuecomment-411561690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44769&attempt_id=6a748a08-396c-4086-bd8c-d8f55d306787)

Attempted: zopfli

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2
shrinking /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/lib/libzopflipng.so.1.0.0
shrinking /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/lib/libzopfli.so.1.0.1
shrinking /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/bin/zopflipng
shrinking /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/bin/zopfli
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/lib  /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2/bin
patching script interpreter paths in /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2
checking for references to /build in /nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2...
/nix/store/4iziyvmvhcwnd3yr5vcy8b88d1nvdipr-zopfli-1.0.2
```
