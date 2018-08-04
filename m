From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.8.1 -> 0.9.0
Date: Sat, 04 Aug 2018 20:47:22 +0000
Message-ID: <44473.c410476624@nixpkgs.nixlore.dev>
In-Reply-To: <44473@nixpkgs.nixlore.dev>
References: <44473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44473#issuecomment-410476624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44473&attempt_id=871b3440-a35c-4989-879b-028959c69f72)

Attempted: ripgrep

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0/man to /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0
shrinking /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0/bin/rg
gzipping man pages under /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0/bin
patching script interpreter paths in /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0
checking for references to /build in /nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0...
/nix/store/wkg7dlanlrfzj9j0ni13fy11wpkz2glz-ripgrep-0.9.0
```
