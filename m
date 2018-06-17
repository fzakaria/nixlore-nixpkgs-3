From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: a10 -> a11
Date: Sun, 17 Jun 2018 16:31:53 +0000
Message-ID: <42098.c397890417@nixpkgs.nixlore.dev>
In-Reply-To: <42098@nixpkgs.nixlore.dev>
References: <42098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42098#issuecomment-397890417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42098&attempt_id=a5beb931-35c4-4f5b-89ca-7ae3223b5d59)

Attempted: looking-glass-client

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11
shrinking /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11/bin/looking-glass-client
shrinking /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11/bin/xlib-shim.so
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11/bin
patching script interpreter paths in /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11
checking for references to /build in /nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11...
/nix/store/v1fvydghmls1bsyjyisb5nvf0znrzyh5-looking-glass-client-a11
```
