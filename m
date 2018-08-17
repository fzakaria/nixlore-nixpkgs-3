From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.7.0 -> 10.9.0
Date: Fri, 17 Aug 2018 03:19:37 +0000
Message-ID: <45172.c413746363@nixpkgs.nixlore.dev>
In-Reply-To: <45172@nixpkgs.nixlore.dev>
References: <45172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45172#issuecomment-413746363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45172&attempt_id=e517b234-5bb7-4f49-ab05-7cf716854b0e)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0
shrinking /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0/bin/node
gzipping man pages under /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0/bin
patching script interpreter paths in /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0
checking for references to /build in /nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0...
/nix/store/7z6pz96hvlyvw93y8vp20hc7ag5krx6g-nodejs-slim-10.9.0
```
