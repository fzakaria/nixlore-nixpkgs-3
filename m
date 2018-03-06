From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 9.3.20 -> 9.3.22, 9.4.15 -> 9.4.17, 9.5.10 -> 9.5.12, 9.6.6 -> 9.6.8, 10.1 -> 10.3
Date: Tue, 06 Mar 2018 18:31:15 +0000
Message-ID: <36386.c370881157@nixpkgs.nixlore.dev>
In-Reply-To: <36386@nixpkgs.nixlore.dev>
References: <36386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36386#issuecomment-370881157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36386&attempt_id=6a33639e-4990-48a8-8182-238959f217d8)

Partial log (click to expand)
```
/nix/store/x0wnyfpz1lngk5mshm10rkdqi4gcr0cr-postgresql-9.6.8/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/x0wnyfpz1lngk5mshm10rkdqi4gcr0cr-postgresql-9.6.8/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqcr7y9vwaivs2dm04k6i29ccxn8k09c-postgresql-9.6.8-lib/lib
patching script interpreter paths in /nix/store/mqcr7y9vwaivs2dm04k6i29ccxn8k09c-postgresql-9.6.8-lib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3z608gnglf82smcwqvdblfjpisv9raga-postgresql-9.6.8-doc
gzipping man pages under /nix/store/jrqrgji7x9vxlb5sk5m3fys5904bx7lz-postgresql-9.6.8-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jrqrgji7x9vxlb5sk5m3fys5904bx7lz-postgresql-9.6.8-man
```
