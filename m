From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2 -> 2.3.2.1
Date: Wed, 11 Jul 2018 13:21:41 +0000
Message-ID: <43351.c404166481@nixpkgs.nixlore.dev>
In-Reply-To: <43351@nixpkgs.nixlore.dev>
References: <43351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43351#issuecomment-404166481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43351&attempt_id=632028df-3875-456c-ae05-ad00564eff42)

Attempted: dovecot

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.2.1.drv-0/dovecot-2.3.2.1/doc'
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.2.1.drv-0/dovecot-2.3.2.1/doc'
post-installation fixup
gzipping man pages under /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/lib  /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/libexec  /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/bin  /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/sbin
patching script interpreter paths in /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1
/nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
moving /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/sbin/* to /nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1/bin
/nix/store/8mvx2w4l6alfjw0hmclwj14agzcbx6x3-dovecot-2.3.2.1
```
