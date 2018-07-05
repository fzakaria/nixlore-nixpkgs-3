From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Asterisk xmpp support
Date: Thu, 05 Jul 2018 22:39:04 +0000
Message-ID: <43060.c402872904@nixpkgs.nixlore.dev>
In-Reply-To: <43060@nixpkgs.nixlore.dev>
References: <43060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43060#issuecomment-402872904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43060&attempt_id=70417d0d-eccd-4911-a1a1-15b9ede61ffb)

Attempted: asterisk-stable, asterisk-lts

Partial log (click to expand)
```
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/var/lib/asterisk/scripts/ast_loggrabber: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/var/lib/asterisk/scripts/ast_logescalator: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/sbin/safe_asterisk: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/sbin/autosupport: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/sbin/astgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/sbin/astversion: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0...
moving /nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/sbin/* to /nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0/bin
/nix/store/ib6byyw0z9d1lfsrdrfxxylld00ac4ki-asterisk-15.3.0
/nix/store/9mqrvj19828sn636xhyg62mc9q708mac-asterisk-13.20.0
```
