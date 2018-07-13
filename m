From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: fix symlink created to match version
Date: Fri, 13 Jul 2018 00:27:27 +0000
Message-ID: <43445.c404690028@nixpkgs.nixlore.dev>
In-Reply-To: <43445@nixpkgs.nixlore.dev>
References: <43445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43445#issuecomment-404690028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43445&attempt_id=0a81b66f-c61c-437b-a5f1-eb14a079ad43)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/bin/yices-smt
shrinking /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/bin/yices-sat
shrinking /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/bin/yices
shrinking /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/lib/libyices.so.2.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/lib  /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0/bin
patching script interpreter paths in /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0
checking for references to /build in /nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0...
/nix/store/7plgga3kfwk1big8hr49vv417f6q2m9l-yices-2.6.0
```
