From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc7: Removed java as a target language
Date: Thu, 03 May 2018 15:09:15 +0000
Message-ID: <39924.c386328989@nixpkgs.nixlore.dev>
In-Reply-To: <39924@nixpkgs.nixlore.dev>
References: <39924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39924#issuecomment-386328989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39924&attempt_id=6c67bab4-fc59-4ed0-9242-6adaee5357df)

Attempted: gcc7

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3a0sxq113fr4jk996h2l10f4612m47p5-gcc-wrapper-7.3.0
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3a0sxq113fr4jk996h2l10f4612m47p5-gcc-wrapper-7.3.0/bin
patching script interpreter paths in /nix/store/3a0sxq113fr4jk996h2l10f4612m47p5-gcc-wrapper-7.3.0
checking for references to /build in /nix/store/3a0sxq113fr4jk996h2l10f4612m47p5-gcc-wrapper-7.3.0...
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
```
