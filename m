From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.2 -> 0.9.3
Date: Wed, 17 Oct 2018 14:05:49 +0000
Message-ID: <48627.c430642219@nixpkgs.nixlore.dev>
In-Reply-To: <48627@nixpkgs.nixlore.dev>
References: <48627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48627#issuecomment-430642219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48627&attempt_id=f3b1e9a9-6172-4ad9-a976-79223b86bc44)

Attempted: restic

Partial log (click to expand)
```
shrinking /nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin/bin
patching script interpreter paths in /nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin
checking for references to /build in /nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin...
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/j830pg6x4s7rfqva0hawcwqrjd2fzn0s-restic-0.9.3-bin
```
