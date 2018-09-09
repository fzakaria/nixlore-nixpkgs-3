From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git, gpgme: use default texinfo
Date: Sun, 09 Sep 2018 00:36:54 +0000
Message-ID: <46404.c419682261@nixpkgs.nixlore.dev>
In-Reply-To: <46404@nixpkgs.nixlore.dev>
References: <46404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46404#issuecomment-419682261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46404&attempt_id=e36d4fc9-0570-4e4f-b5f2-c7f872447c95)

Attempted: git, gpgme

Partial log (click to expand)
```
shrinking /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/bin/gpg
shrinking /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/bin/kbxutil
gzipping man pages under /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/share/man/
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/lib  /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/libexec  /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/bin  /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/sbin
patching script interpreter paths in /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10
checking for references to /build in /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10...
moving /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/sbin/* to /nix/store/7msrysm6bbgvcs0dr5508nxah3lnj113-gnupg-2.2.10/bin
cannot build derivation '/nix/store/km2mhvy8nzaw1gpax0yvqacrs53j0ks7-gpgme-1.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iyxzx4iy0d8wvkp1d6mfyz3amh7v179a-git-2.18.0.drv', '/nix/store/km2mhvy8nzaw1gpax0yvqacrs53j0ks7-gpgme-1.11.1.drv' failed
```
