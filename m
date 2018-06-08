From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.13.0 -> 3.15.0
Date: Fri, 08 Jun 2018 05:45:13 +0000
Message-ID: <41656.c395654230@nixpkgs.nixlore.dev>
In-Reply-To: <41656@nixpkgs.nixlore.dev>
References: <41656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41656#issuecomment-395654230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41656&attempt_id=afc554e1-d5c2-4741-9770-32918e5c32de)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m9i3wc77bp6zx5raaqyckclskx1nf5nx-wolfssl-3.15.0-doc
checking for references to /build in /nix/store/m9i3wc77bp6zx5raaqyckclskx1nf5nx-wolfssl-3.15.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/fzaccfc877gra8fbznvwjicp5nsspzyh-wolfssl-3.15.0-lib
shrinking /nix/store/fzaccfc877gra8fbznvwjicp5nsspzyh-wolfssl-3.15.0-lib/lib/libwolfssl.so.17.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzaccfc877gra8fbznvwjicp5nsspzyh-wolfssl-3.15.0-lib/lib
patching script interpreter paths in /nix/store/fzaccfc877gra8fbznvwjicp5nsspzyh-wolfssl-3.15.0-lib
checking for references to /build in /nix/store/fzaccfc877gra8fbznvwjicp5nsspzyh-wolfssl-3.15.0-lib...
/nix/store/ly4zlbz29y42q3783m2fsvx18kzndd0g-wolfssl-3.15.0
```
