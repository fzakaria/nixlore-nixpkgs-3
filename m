From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.22 -> 4.1.23
Date: Wed, 08 Aug 2018 18:58:18 +0000
Message-ID: <44737.c411515348@nixpkgs.nixlore.dev>
In-Reply-To: <44737@nixpkgs.nixlore.dev>
References: <44737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44737#issuecomment-411515348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44737&attempt_id=de3c8398-0043-4d9f-9d15-689ea8cbefd6)

Attempted: nsd

Partial log (click to expand)
```
./install-sh -c -m 644 nsd-control.8 /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/share/man/man8/nsd-control.8
./install-sh -c -m 644 nsd.conf.5 /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/share/man/man5/nsd.conf.5
post-installation fixup
gzipping man pages under /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/sbin
patching script interpreter paths in /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23
/nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
moving /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/sbin/* to /nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23/bin
/nix/store/m3phpsrd8nnnzmdx4l5vxkdv1lpnpd6v-nsd-4.1.23
```
