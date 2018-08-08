From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.9.7 -> 0.10.0
Date: Wed, 08 Aug 2018 09:21:17 +0000
Message-ID: <44693.c411343232@nixpkgs.nixlore.dev>
In-Reply-To: <44693@nixpkgs.nixlore.dev>
References: <44693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44693#issuecomment-411343232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44693&attempt_id=5c69114f-0fe0-432a-91dc-ae195121a2fa)

Attempted: shaarli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pb8i7n484w482vv3668k6dmxqxd5iggk-shaarli-0.10.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pb8i7n484w482vv3668k6dmxqxd5iggk-shaarli-0.10.0
checking for references to /build in /nix/store/pb8i7n484w482vv3668k6dmxqxd5iggk-shaarli-0.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/b75a0nxm4iknadr5kiwsjd80c8ilnzd6-shaarli-0.10.0-doc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b75a0nxm4iknadr5kiwsjd80c8ilnzd6-shaarli-0.10.0-doc
checking for references to /build in /nix/store/b75a0nxm4iknadr5kiwsjd80c8ilnzd6-shaarli-0.10.0-doc...
/nix/store/pb8i7n484w482vv3668k6dmxqxd5iggk-shaarli-0.10.0
```
