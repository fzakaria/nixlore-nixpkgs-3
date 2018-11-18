From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_11: 11.0 -> 11.1
Date: Sun, 18 Nov 2018 23:58:31 +0000
Message-ID: <50646.c439738065@nixpkgs.nixlore.dev>
In-Reply-To: <50646@nixpkgs.nixlore.dev>
References: <50646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50646#issuecomment-439738065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50646&attempt_id=df58a7d1-b858-422a-83c1-7c5a39892f33)

Attempted: postgresql_11

Partial log (click to expand)
```
/nix/store/isfggvc6946vj9c7f10slyy9gyx9z40k-postgresql-11.1/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/isfggvc6946vj9c7f10slyy9gyx9z40k-postgresql-11.1/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdfysnlpdvzwswwjhyd3hjzla2n66nd7-postgresql-11.1-lib/lib
patching script interpreter paths in /nix/store/zdfysnlpdvzwswwjhyd3hjzla2n66nd7-postgresql-11.1-lib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/knpn2mdv0r1y89lqzhb4z9qpk8hx5bqp-postgresql-11.1-doc
gzipping man pages under /nix/store/0kyld5a65caxphhgjvn6njl55z6l1frc-postgresql-11.1-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0kyld5a65caxphhgjvn6njl55z6l1frc-postgresql-11.1-man
```
