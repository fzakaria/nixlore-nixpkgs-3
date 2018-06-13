From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.103 -> 3.104
Date: Wed, 13 Jun 2018 16:42:31 +0000
Message-ID: <41931.c397006082@nixpkgs.nixlore.dev>
In-Reply-To: <41931@nixpkgs.nixlore.dev>
References: <41931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41931#issuecomment-397006082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41931&attempt_id=cfc888ad-5f1f-4dbf-851c-c92c0a9246ba)

Attempted: xawtv

Partial log (click to expand)
```
shrinking /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/bin/showriff
shrinking /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/bin/record
shrinking /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/bin/dump-mixers
gzipping man pages under /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/lib  /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/bin
patching script interpreter paths in /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104
/nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104/bin/subtitles: interpreter directive changed from " /bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104...
/nix/store/072v7wbvirz7v80qbdwc8rdxp46lycyy-xawtv-3.104
```
