From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qemu: 2.11.1 -> 2.11.2
Date: Thu, 16 Aug 2018 19:42:25 +0000
Message-ID: <45136.c413661951@nixpkgs.nixlore.dev>
In-Reply-To: <45136@nixpkgs.nixlore.dev>
References: <45136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45136#issuecomment-413661951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45136&attempt_id=14462ba8-8c53-4b73-a8c6-44fc2d415e32)

Attempted: qemu

Partial log (click to expand)
```
install -d -m 0755 "/nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2/bin"
install -c -m 0755 qemu-system-xtensaeb  "/nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2/bin"
strip "/nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2/bin/qemu-system-xtensaeb"
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2/share/man/
strip is /nix/store/q4mjflkrrpvajlawjngyr0d1bhpyb5ij-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2/bin
patching script interpreter paths in /nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2
/nix/store/am4znxfnamkrrirf59v6p206b8b2b36m-qemu-2.11.2
```
