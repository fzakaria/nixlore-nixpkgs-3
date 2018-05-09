From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext4magic: init at 0.3.2
Date: Wed, 09 May 2018 05:55:20 +0000
Message-ID: <40148.c387628346@nixpkgs.nixlore.dev>
In-Reply-To: <40148@nixpkgs.nixlore.dev>
References: <40148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40148#issuecomment-387628346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40148&attempt_id=2dd24e8f-ae44-487e-b11e-12e086c9e2af)

Attempted: ext4magic

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2
shrinking /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2/sbin/ext4magic
gzipping man pages under /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2/sbin
patching script interpreter paths in /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2
checking for references to /build in /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2...
moving /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2/sbin/* to /nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2/bin
/nix/store/xv8sffl19rfhp1z1jrvg289x95hgw7zc-ext4magic-0.3.2
```
