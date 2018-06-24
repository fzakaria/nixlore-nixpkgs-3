From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180512 -> 20180622
Date: Sun, 24 Jun 2018 03:46:25 +0000
Message-ID: <42479.c399726797@nixpkgs.nixlore.dev>
In-Reply-To: <42479@nixpkgs.nixlore.dev>
References: <42479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42479#issuecomment-399726797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42479&attempt_id=e4a5e017-4168-4ea9-90ef-6a507b33185b)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/libexec  /nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/bin
patching script interpreter paths in /nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/9g5v9c8dkwm6w9jjc89xabxsmsya9hx2-perl-5.24.3/bin/perl -w"
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622...
/nix/store/q83479bagijj7halvlgbbp5dp0xnwwg2-neomutt-20180622
```
