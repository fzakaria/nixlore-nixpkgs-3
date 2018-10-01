From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Mon, 01 Oct 2018 23:26:40 +0000
Message-ID: <47556.c426096804@nixpkgs.nixlore.dev>
In-Reply-To: <47556@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#issuecomment-426096804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47556&attempt_id=d4b89989-98b8-430f-bb6b-9e210170b3d4)

Attempted: fd

Partial log (click to expand)
```
test result: ok. 36 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
moving /nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0/man to /nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0/share/man
gzipping man pages under /nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0/bin
patching script interpreter paths in /nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0
/nix/store/24f19d9ay5wvfr0adfpp6x5raglr16b9-fd-7.1.0
```
