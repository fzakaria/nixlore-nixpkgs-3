From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Tue, 13 Mar 2018 18:07:04 +0000
Message-ID: <36910.c372763431@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-372763431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36910&attempt_id=b4cd3933-4e39-4510-9d84-67c5f971cf43)

Attempted: nodejs

Partial log (click to expand)
```
shrinking /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0/bin/node
gzipping man pages under /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0/lib  /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0/bin 
patching script interpreter paths in /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/9s53ngi4d4wzca7g25qpz15v9pr570sn-nodejs-6.13.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/sp4dwyn6knwkyin9l456yklx7p0jb8mb-nodejs-6.13.0-headers
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/sp4dwyn6knwkyin9l456yklx7p0jb8mb-nodejs-6.13.0-headers
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/sp4dwyn6knwkyin9l456yklx7p0jb8mb-nodejs-6.13.0-headers...
```
