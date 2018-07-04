From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-otp: 1.1.0 -> 1.1.1
Date: Wed, 04 Jul 2018 03:52:13 +0000
Message-ID: <42973.c402355542@nixpkgs.nixlore.dev>
In-Reply-To: <42973@nixpkgs.nixlore.dev>
References: <42973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42973#issuecomment-402355542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42973&attempt_id=e0c467f1-5110-4146-99d5-21663a513431)

Attempted: passExtensions.pass-otp

Partial log (click to expand)
```

pass-otp is installed succesfully

post-installation fixup
gzipping man pages under /nix/store/6pmva9bnj5i9ym4vi5df9p2246ajg4sz-pass-otp-1.1.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pmva9bnj5i9ym4vi5df9p2246ajg4sz-pass-otp-1.1.1/lib
patching script interpreter paths in /nix/store/6pmva9bnj5i9ym4vi5df9p2246ajg4sz-pass-otp-1.1.1
/nix/store/6pmva9bnj5i9ym4vi5df9p2246ajg4sz-pass-otp-1.1.1/lib/password-store/extensions/otp.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/6pmva9bnj5i9ym4vi5df9p2246ajg4sz-pass-otp-1.1.1
```
