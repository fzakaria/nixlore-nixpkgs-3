From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:53:41 +0000
Message-ID: <45520.c415596769@nixpkgs.nixlore.dev>
In-Reply-To: <45520@nixpkgs.nixlore.dev>
References: <45520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45520#issuecomment-415596769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45520&attempt_id=883e96b5-68cb-4fa3-9bf8-de113e968c6e)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/lib/libpadthv1_ui.so.0.9.2
shrinking /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/lib/libpadthv1.so.0.9.2
gzipping man pages under /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/lib  /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2/bin
patching script interpreter paths in /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2
checking for references to /build in /nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2...
postPatchMkspecs
/nix/store/v3i6jkilfgc3vzwkrdv5lsp8kvjd9siz-padthv1-0.9.2
```
