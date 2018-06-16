From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning: 2.1.0 -> 2.1.2
Date: Sat, 16 Jun 2018 19:37:58 +0000
Message-ID: <42109.c397834708@nixpkgs.nixlore.dev>
In-Reply-To: <42109@nixpkgs.nixlore.dev>
References: <42109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42109#issuecomment-397834708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42109&attempt_id=cccbdcfc-3fc1-4c14-8e35-6c17184c6da8)

Attempted: lightning

Partial log (click to expand)
```
make[2]: Leaving directory '/build/lightning-2.1.2'
make[1]: Leaving directory '/build/lightning-2.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2
shrinking /nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2/lib/liblightning.so.1.0.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2/lib
patching script interpreter paths in /nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2
checking for references to /build in /nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2...
/nix/store/igxq11ci32a8jixvhxj181x61vzjf9wg-lightning-2.1.2
```
