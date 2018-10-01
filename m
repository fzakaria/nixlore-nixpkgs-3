From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 2018-08-30 -> 0.2.0
Date: Mon, 01 Oct 2018 11:22:26 +0000
Message-ID: <47591.c425873120@nixpkgs.nixlore.dev>
In-Reply-To: <47591@nixpkgs.nixlore.dev>
References: <47591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47591#issuecomment-425873120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47591&attempt_id=2354a07f-d57a-42ae-814f-d0c59907aee2)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/lyxwdfcx73cz2aszpmbf98mnbizlca06-alacritty-unstable-0.2.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyxwdfcx73cz2aszpmbf98mnbizlca06-alacritty-unstable-0.2.0/bin
patching script interpreter paths in /nix/store/lyxwdfcx73cz2aszpmbf98mnbizlca06-alacritty-unstable-0.2.0
checking for references to /build in /nix/store/lyxwdfcx73cz2aszpmbf98mnbizlca06-alacritty-unstable-0.2.0...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f7iws1iglww8qdqy8lcvbrfvkfifad7w-alacritty-unstable-0.2.0-terminfo
checking for references to /build in /nix/store/f7iws1iglww8qdqy8lcvbrfvkfifad7w-alacritty-unstable-0.2.0-terminfo...
/nix/store/lyxwdfcx73cz2aszpmbf98mnbizlca06-alacritty-unstable-0.2.0
```
