From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone: add support for various filesystems
Date: Tue, 17 Apr 2018 19:20:36 +0000
Message-ID: <39080.c382110825@nixpkgs.nixlore.dev>
In-Reply-To: <39080@nixpkgs.nixlore.dev>
References: <39080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39080#issuecomment-382110825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39080&attempt_id=8ff3f890-cc31-4e20-a648-265d9ecab729)

Attempted: partclone

Partial log (click to expand)
```
shrinking /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/sbin/partclone.extfs
shrinking /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/sbin/partclone.ntfsfixboot
shrinking /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/sbin/partclone.info
gzipping man pages under /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/sbin
patching script interpreter paths in /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11
checking for references to /build in /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11...
moving /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/sbin/* to /nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11/bin
/nix/store/n2y8zmnn72g4y702dddlacswxq97f54v-partclone-0.3.11
```
