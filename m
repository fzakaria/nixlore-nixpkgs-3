From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] browsh: init at 1.4.10
Date: Tue, 31 Jul 2018 10:04:29 +0000
Message-ID: <44251.c409167205@nixpkgs.nixlore.dev>
In-Reply-To: <44251@nixpkgs.nixlore.dev>
References: <44251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44251#issuecomment-409167205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44251&attempt_id=87e27e95-6016-46ea-bd38-1db7778fb080)

Attempted: browsh

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin
shrinking /nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin/bin/browsh
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin/bin
patching script interpreter paths in /nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin
checking for references to /build in /nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/5rl4azqragmq50wmx1d09xy75m5ybi0h-browsh-1.4.10-bin
```
