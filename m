From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 18:54:09 +0000
Message-ID: <39790.c385756217@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385756217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=f2e1a0db-74e6-4fc2-9d28-53718f6ea895)

Attempted: mailutils

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-mailutils-3.4.drv-0/mailutils-3.4/mimeview'
post-installation fixup
gzipping man pages under /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/lib  /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/libexec  /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/bin  /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/sbin
patching script interpreter paths in /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4
/nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/bin/guimb: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/bin/mailutils-config: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/sbin/* to /nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4/bin
/nix/store/vc2cxpd0w0d7y6m2zxiglvybnh1i9hig-mailutils-3.4
```
