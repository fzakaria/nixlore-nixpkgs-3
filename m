From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispell: fix compilation on Darwin
Date: Wed, 13 Jun 2018 23:15:18 +0000
Message-ID: <41951.c397117452@nixpkgs.nixlore.dev>
In-Reply-To: <41951@nixpkgs.nixlore.dev>
References: <41951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41951#issuecomment-397117452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41951&attempt_id=4e7ec0fd-eb73-4bde-bf92-6270899cd5c2)

Attempted: ispell

Partial log (click to expand)
```
+ rm -f english.hash
+ ln americanmed.hash english.hash
post-installation fixup
gzipping man pages under /nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/lib  /nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/bin
patching script interpreter paths in /nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02
/nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/bin/findaffix: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/bin/munchlist: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/89apsqgvrz66hj4bx5pqz45ri8d5ylgg-ispell-3.3.02/bin/tryaffix: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
```
