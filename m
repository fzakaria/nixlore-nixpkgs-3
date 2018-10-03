From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxp: 1.4.0 -> 1.4.2
Date: Wed, 03 Oct 2018 09:20:19 +0000
Message-ID: <47726.c426567956@nixpkgs.nixlore.dev>
In-Reply-To: <47726@nixpkgs.nixlore.dev>
References: <47726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47726#issuecomment-426567956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47726&attempt_id=f50ebbb3-69ea-4195-aa30-9e5574d0109f)

Attempted: tmuxp

Partial log (click to expand)
```
Successfully installed tmuxp-1.4.2
/build/tmuxp-1.4.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2/lib  /nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2/bin
patching script interpreter paths in /nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2
checking for references to /build in /nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2...
wrapping `/nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2/bin/tmuxp'...
/nix/store/p7v2ks9qd8xkn2yrxfzk950a7a1017qb-tmuxp-1.4.2
```
