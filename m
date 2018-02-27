From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keychain: 2.8.3 -> 2.8.5
Date: Tue, 27 Feb 2018 05:09:25 +0000
Message-ID: <35740.c368749329@nixpkgs.nixlore.dev>
In-Reply-To: <35740@nixpkgs.nixlore.dev>
References: <35740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35740#issuecomment-368749329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35740&attempt_id=1a808cd0-6c8e-4d6a-b2c6-c8ebdfde82aa)

Partial log (click to expand)
```
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
make: Nothing to be done for 'all'.
installing
post-installation fixup
gzipping man pages under /nix/store/sz42rwswk77nf710hp1g3hv0sm1g8xgr-keychain-2.8.5/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sz42rwswk77nf710hp1g3hv0sm1g8xgr-keychain-2.8.5/bin
patching script interpreter paths in /nix/store/sz42rwswk77nf710hp1g3hv0sm1g8xgr-keychain-2.8.5
/nix/store/sz42rwswk77nf710hp1g3hv0sm1g8xgr-keychain-2.8.5/bin/.keychain-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/sz42rwswk77nf710hp1g3hv0sm1g8xgr-keychain-2.8.5
```
