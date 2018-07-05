From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Asterisk xmpp support
Date: Thu, 05 Jul 2018 00:31:26 +0000
Message-ID: <43060.c402576090@nixpkgs.nixlore.dev>
In-Reply-To: <43060@nixpkgs.nixlore.dev>
References: <43060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43060#issuecomment-402576090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43060&attempt_id=c9290952-f49a-4f8f-8219-457f65da0f15)

Attempted: asterisk, iksemel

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
/nix/store/fcpzk1aay8m8ml9xznmr5g5iqvn9v43c-iksemel-1.4.2
```
