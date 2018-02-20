From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 2017-10-29 -> 1.11.0
Date: Tue, 20 Feb 2018 21:08:27 +0000
Message-ID: <35240.c367119842@nixpkgs.nixlore.dev>
In-Reply-To: <35240@nixpkgs.nixlore.dev>
References: <35240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35240#issuecomment-367119842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35240&attempt_id=962aa237-f914-4ca8-9a21-b96811b93378)

Partial log (click to expand)
```
/nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0/bin /tmp/nix-build-rustup-1.11.0.drv-0/source
/tmp/nix-build-rustup-1.11.0.drv-0/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0
shrinking /nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0/bin/rustup
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0/bin 
patching script interpreter paths in /nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0
checking for references to /tmp/nix-build-rustup-1.11.0.drv-0 in /nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0...
/nix/store/z9zg61jxxk2cibmrm3a8mchga8d3zv4i-rustup-1.11.0
```
