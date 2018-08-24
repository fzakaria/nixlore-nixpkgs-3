From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charybdis: 4.1 -> 4.1.1
Date: Fri, 24 Aug 2018 20:19:49 +0000
Message-ID: <45606.c415871700@nixpkgs.nixlore.dev>
In-Reply-To: <45606@nixpkgs.nixlore.dev>
References: <45606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45606#issuecomment-415871700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45606&attempt_id=805d3058-d244-4e63-8b52-d87c07b00f3e)

Attempted: charybdis

Partial log (click to expand)
```
shrinking /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/bin/wsockd
shrinking /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/bin/ssld
shrinking /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/bin/charybdis
shrinking /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/lib/libircd.so
shrinking /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/lib/librb.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/lib  /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1/bin
patching script interpreter paths in /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1
checking for references to /build in /nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1...
/nix/store/zm7yd42yrysl4caf9bxjzx3q5nhg77bm-charybdis-4.1.1
```
