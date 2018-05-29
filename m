From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.0.0 -> 10.3.0
Date: Tue, 29 May 2018 11:59:57 +0000
Message-ID: <41172.c392750917@nixpkgs.nixlore.dev>
In-Reply-To: <41172@nixpkgs.nixlore.dev>
References: <41172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41172#issuecomment-392750917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41172&attempt_id=66765ef2-5b37-46e2-b50a-c0976a4b4278)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1
shrinking /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1/bin/node
gzipping man pages under /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1/lib  /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1/bin
patching script interpreter paths in /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1
checking for references to /build in /nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1...
/nix/store/1nin061lbc2zbb3gjjv8bn0wb4saxqlq-nodejs-10.2.1
```
