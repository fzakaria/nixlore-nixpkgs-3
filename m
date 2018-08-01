From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Wed, 01 Aug 2018 19:04:43 +0000
Message-ID: <40575.c409687109@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-409687109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=e9313ec8-6379-4441-acab-8ce6fd07dcc3)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2
shrinking /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2/bin/cargo-install-update-config
shrinking /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2/lib/cargo-update/build_script_build
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2/lib  /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2
checking for references to /build in /nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2...
/nix/store/afks1k9j8jl3x2226b3yrr5d7jmy2l98-cargo-update-1.5.2
```
