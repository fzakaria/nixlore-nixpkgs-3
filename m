From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.1.0 -> 2.0.0
Date: Mon, 25 Jun 2018 14:45:56 +0000
Message-ID: <42566.c399977754@nixpkgs.nixlore.dev>
In-Reply-To: <42566@nixpkgs.nixlore.dev>
References: <42566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42566#issuecomment-399977754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42566&attempt_id=9d9fb625-d86b-4ee4-a645-b8fb706531ac)

Attempted: fac

Partial log (click to expand)
```
Moving /nix/store/wsjn1x189aw3k9wdvix6j2a9yj15nfg8-fac-2.0.0/share/man to /nix/store/c662gbllrvzr0kgydji8d18bzv2fpm83-fac-2.0.0-bin/share/man
rmdir: failed to remove '/nix/store/wsjn1x189aw3k9wdvix6j2a9yj15nfg8-fac-2.0.0/share': Directory not empty
gzipping man pages under /nix/store/c662gbllrvzr0kgydji8d18bzv2fpm83-fac-2.0.0-bin/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c662gbllrvzr0kgydji8d18bzv2fpm83-fac-2.0.0-bin/bin
patching script interpreter paths in /nix/store/c662gbllrvzr0kgydji8d18bzv2fpm83-fac-2.0.0-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wsjn1x189aw3k9wdvix6j2a9yj15nfg8-fac-2.0.0
/nix/store/wsjn1x189aw3k9wdvix6j2a9yj15nfg8-fac-2.0.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh -e"
/nix/store/c662gbllrvzr0kgydji8d18bzv2fpm83-fac-2.0.0-bin
```
