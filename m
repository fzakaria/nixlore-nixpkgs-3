From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext4magic: init at 0.3.2
Date: Wed, 09 May 2018 06:05:07 +0000
Message-ID: <40148.c387629974@nixpkgs.nixlore.dev>
In-Reply-To: <40148@nixpkgs.nixlore.dev>
References: <40148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40148#issuecomment-387629974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40148&attempt_id=6a3a4655-5a5e-44e8-9bdd-b9a4f01c4866)

Attempted: ext4magic

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2
shrinking /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2/sbin/ext4magic
gzipping man pages under /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2/sbin
patching script interpreter paths in /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2
checking for references to /build in /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2...
moving /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2/sbin/* to /nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2/bin
/nix/store/5xp272i6h37ky7qi2b337bsiy9nqgd87-ext4magic-0.3.2
```
