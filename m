From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2djvu: 0.9.10 -> 0.9.11
Date: Fri, 09 Nov 2018 12:56:46 +0000
Message-ID: <50017.c437351870@nixpkgs.nixlore.dev>
In-Reply-To: <50017@nixpkgs.nixlore.dev>
References: <50017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50017#issuecomment-437351870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50017&attempt_id=6b317eba-0edb-4ff1-ae66-08829e4f77d2)

Attempted: pdf2djvu

Partial log (click to expand)
```
$ /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 po/pt.mo /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11/share/locale/pt/LC_MESSAGES/pdf2djvu.mo
$ /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -d /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11/share/locale/de/LC_MESSAGES
$ /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 po/de.mo /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11/share/locale/de/LC_MESSAGES/pdf2djvu.mo
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11/bin
patching script interpreter paths in /nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11
/nix/store/vync610y0dg18fd7zbvgcfq7bdxqvxzk-pdf2djvu-0.9.11
```
