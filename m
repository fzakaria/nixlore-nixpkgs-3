From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 14:46:22 +0000
Message-ID: <49270.c433626777@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#issuecomment-433626777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49270&attempt_id=ec4ff6a8-7044-42de-8c01-7b6c0918be66)

Attempted: gnupg

The following builds were skipped because they don't evaluate on x86_64-darwin: pinentry

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnupg-2.2.10.drv-0/gnupg-2.2.10'
post-installation fixup
gzipping man pages under /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/lib  /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/libexec  /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/bin  /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/sbin
patching script interpreter paths in /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10
/nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
moving /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/sbin/* to /nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10/bin
/nix/store/nxggndlhnd0nbbj1jb6j9lshrhl7144f-gnupg-2.2.10
```
