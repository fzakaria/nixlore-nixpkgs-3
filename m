From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg1orig: 1.4.22 -> 1.4.23
Date: Thu, 14 Jun 2018 15:05:42 +0000
Message-ID: <42015.c397329045@nixpkgs.nixlore.dev>
In-Reply-To: <42015@nixpkgs.nixlore.dev>
References: <42015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42015#issuecomment-397329045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42015&attempt_id=5abed706-397a-4887-94c5-cacf54c6967b)

Attempted: gnupg1orig

Partial log (click to expand)
```
shrinking /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/libexec/gnupg/gpgkeys_curl
shrinking /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/bin/gpgv
shrinking /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/bin/gpg
shrinking /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/bin/gpgsplit
gzipping man pages under /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/libexec  /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/bin
patching script interpreter paths in /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23
/nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23/bin/gpg-zip: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bxq2w522d82qykwqi8wscm4v105zs2bq-gnupg-1.4.23...
```
