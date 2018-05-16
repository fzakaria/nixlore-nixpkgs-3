From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Wed, 16 May 2018 19:43:39 +0000
Message-ID: <40575.c389642181@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-389642181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=e6e28ac4-975c-445e-895f-8720e0d1308e)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2
shrinking /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2/bin/cargo-install-update-config
shrinking /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2/lib/cargo-update/build_script_build
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2/lib  /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2
checking for references to /build in /nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2...
/nix/store/w6pn67dy557wv31igvkcv701ndk0cr3b-cargo-update-1.5.2
```
