From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeralpg: 2.2 -> 2.5
Date: Sun, 08 Jul 2018 10:04:13 +0000
Message-ID: <43207.c403276691@nixpkgs.nixlore.dev>
In-Reply-To: <43207@nixpkgs.nixlore.dev>
References: <43207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43207#issuecomment-403276691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43207&attempt_id=085fc7ba-f984-464c-bbcc-b5ac32b90653)

Attempted: ephemeralpg

Partial log (click to expand)
```
install -m 644 pg_tmp.1 /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/man/man1
install -m 644 getsocket.1 /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/man/man1
post-installation fixup
moving /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/man to /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/share/man
gzipping man pages under /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/bin
patching script interpreter paths in /nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5
/nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5/bin/.pg_tmp-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/9yy4dj8r2r95621gsi61k911wc4gycis-ephemeralpg-2.5
```
