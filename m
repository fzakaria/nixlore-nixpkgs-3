From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Mon, 28 May 2018 09:54:06 +0000
Message-ID: <40771.c392479777@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#issuecomment-392479777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40771&attempt_id=32510d4b-8c0f-43eb-9301-467946358b54)

Attempted: s-tar

Partial log (click to expand)
```
shrinking /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/bin/star
shrinking /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/bin/star_sym
shrinking /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/bin/tartest
gzipping man pages under /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/lib  /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/bin
patching script interpreter paths in /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3
/nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/share/doc/star/testscripts/mk: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3/share/doc/star/testscripts/mk2: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7y6qhmii1l6n0xnzi9ksj7dfi8xzpnzn-s-tar-1.5.3...
```
