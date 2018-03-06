From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 9.3.20 -> 9.3.22, 9.4.15 -> 9.4.17, 9.5.10 -> 9.5.12, 9.6.6 -> 9.6.8, 10.1 -> 10.3
Date: Tue, 06 Mar 2018 18:27:45 +0000
Message-ID: <36386.c370879985@nixpkgs.nixlore.dev>
In-Reply-To: <36386@nixpkgs.nixlore.dev>
References: <36386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36386#issuecomment-370879985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36386&attempt_id=c681f980-e09b-4698-97fe-2d364530f9dc)

Partial log (click to expand)
```
/nix/store/w3a88zk1npggf35vwp260xb97hv68cml-postgresql-9.3.22/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/w3a88zk1npggf35vwp260xb97hv68cml-postgresql-9.3.22/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7m7krf3yh0fkixxw4ar38ycfl31086l7-postgresql-9.3.22-lib/lib
patching script interpreter paths in /nix/store/7m7krf3yh0fkixxw4ar38ycfl31086l7-postgresql-9.3.22-lib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r1g40s48sr9gajqyhdhaj80z3wp42gly-postgresql-9.3.22-doc
gzipping man pages under /nix/store/rzdrgnj2dg7zy1fgmxf8ccckqayqnhja-postgresql-9.3.22-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rzdrgnj2dg7zy1fgmxf8ccckqayqnhja-postgresql-9.3.22-man
```
