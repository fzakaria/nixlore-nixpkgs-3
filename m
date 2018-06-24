From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 4.0.2 -> 5.0.0
Date: Sun, 24 Jun 2018 03:39:52 +0000
Message-ID: <42477.c399726584@nixpkgs.nixlore.dev>
In-Reply-To: <42477@nixpkgs.nixlore.dev>
References: <42477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42477#issuecomment-399726584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42477&attempt_id=0576c73b-f1d1-4e13-8e4b-a4d54e1f4edc)

Attempted: neofetch

Partial log (click to expand)
```
no configure script, doing nothing
installing
install flags: PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc install
post-installation fixup
gzipping man pages under /nix/store/vlha3m593l21ryjnlbmjbd5hrh3ys39a-neofetch-5.0.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlha3m593l21ryjnlbmjbd5hrh3ys39a-neofetch-5.0.0/bin
patching script interpreter paths in /nix/store/vlha3m593l21ryjnlbmjbd5hrh3ys39a-neofetch-5.0.0
/nix/store/vlha3m593l21ryjnlbmjbd5hrh3ys39a-neofetch-5.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/vlha3m593l21ryjnlbmjbd5hrh3ys39a-neofetch-5.0.0
```
