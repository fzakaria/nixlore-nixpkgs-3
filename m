From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.2.6 -> 3.2.7
Date: Sat, 10 Nov 2018 06:31:48 +0000
Message-ID: <50130.c437562420@nixpkgs.nixlore.dev>
In-Reply-To: <50130@nixpkgs.nixlore.dev>
References: <50130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50130#issuecomment-437562420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50130&attempt_id=1bf2c3b1-1ac0-45c2-9006-b6a82e40c142)

Attempted: eudev

Partial log (click to expand)
```
shrinking /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/lib/udev/collect
shrinking /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/lib/udev/cdrom_id
shrinking /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/lib/udev/ata_id
shrinking /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/lib/libudev.so.1.6.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/lib  /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/bin  /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/sbin
patching script interpreter paths in /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7
checking for references to /build in /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7...
moving /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/sbin/* to /nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7/bin
/nix/store/rdgh55f7pfg2fpz1is76kinh9rwiqpgp-eudev-3.2.7
```
