From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.4 -> 1.9.5
Date: Sun, 15 Apr 2018 06:32:43 +0000
Message-ID: <38955.c381383735@nixpkgs.nixlore.dev>
In-Reply-To: <38955@nixpkgs.nixlore.dev>
References: <38955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38955#issuecomment-381383735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38955&attempt_id=8a4ba155-0087-4c00-906d-5d0c0f3ee488)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/bin/mutt
gzipping man pages under /nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/bin
patching script interpreter paths in /nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5
/nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
/nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5...
/nix/store/524wj2fqy93hvvi1574zb4xg04w4h16p-mutt-1.9.5
```
