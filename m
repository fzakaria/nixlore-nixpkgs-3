From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 3.6.1 -> 3.7.0
Date: Sat, 10 Nov 2018 09:56:12 +0000
Message-ID: <50151.c437572301@nixpkgs.nixlore.dev>
In-Reply-To: <50151@nixpkgs.nixlore.dev>
References: <50151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50151#issuecomment-437572301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50151&attempt_id=e39eff36-d611-43f5-82ad-5952e5ece89f)

Attempted: copyq

Partial log (click to expand)
```
shrinking /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/lib/copyq/plugins/libitemsync.so
shrinking /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/lib/copyq/plugins/libitemimage.so
shrinking /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/lib/copyq/plugins/libitempinned.so
gzipping man pages under /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/lib  /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0/bin
patching script interpreter paths in /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0
checking for references to /build in /nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0...
postPatchMkspecs
/nix/store/7jwf5x7fpiycjbxm3niyv0v9hk078vvy-CopyQ-3.7.0
```
