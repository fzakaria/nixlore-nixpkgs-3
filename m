From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.53 -> 21.55
Date: Sun, 24 Jun 2018 05:33:06 +0000
Message-ID: <42491.c399730900@nixpkgs.nixlore.dev>
In-Reply-To: <42491@nixpkgs.nixlore.dev>
References: <42491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42491#issuecomment-399730900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42491&attempt_id=2c293a0a-d0c4-4df7-8f0e-99d539301c40)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin/mk_isdnhwdb
shrinking /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin/check_hd
shrinking /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin/hwinfo
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/lib  /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin
patching script interpreter paths in /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55
/nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55...
/nix/store/rf5wqm198fna6gas2sxyzmz6jgk38hvr-hwinfo-21.55
```
