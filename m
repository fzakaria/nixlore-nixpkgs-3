From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Wed, 15 Aug 2018 23:16:41 +0000
Message-ID: <45090.c413369271@nixpkgs.nixlore.dev>
In-Reply-To: <45090@nixpkgs.nixlore.dev>
References: <45090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45090#issuecomment-413369271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45090&attempt_id=72659293-c45f-4109-a84c-fc213ca582e1)

Attempted: samba

Partial log (click to expand)
```
/nix/store/54iz4dfqk0kziz9jdc7kr8w310rcz7q6-samba-4.7.9/bin/pidl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/dh0p5jg7ympcljg6lq5k8fycbx8cd40k-perl-5.24.4/bin/perl"
/nix/store/54iz4dfqk0kziz9jdc7kr8w310rcz7q6-samba-4.7.9/bin/smbtar: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
moving /nix/store/54iz4dfqk0kziz9jdc7kr8w310rcz7q6-samba-4.7.9/sbin/* to /nix/store/54iz4dfqk0kziz9jdc7kr8w310rcz7q6-samba-4.7.9/bin
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sc94i740kbnlx9x5y44xav7y9709v3mq-samba-4.7.9-dev/lib
patching script interpreter paths in /nix/store/sc94i740kbnlx9x5y44xav7y9709v3mq-samba-4.7.9-dev
gzipping man pages under /nix/store/d55h1bxii1gac74b6gc55wj42z84cazc-samba-4.7.9-man/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/d55h1bxii1gac74b6gc55wj42z84cazc-samba-4.7.9-man
/nix/store/54iz4dfqk0kziz9jdc7kr8w310rcz7q6-samba-4.7.9
```
