From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add jupyter notebook support
Date: Sun, 25 Nov 2018 15:10:27 +0000
Message-ID: <51030.c441447362@nixpkgs.nixlore.dev>
In-Reply-To: <51030@nixpkgs.nixlore.dev>
References: <51030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51030#issuecomment-441447362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51030&attempt_id=a5b344f9-fae7-4871-a6bf-d776cd4c9d84)

Attempted: sage

Partial log (click to expand)
```
configuring
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j4c8nkadw1mfn87v47y105z1a5fabsvr-sage-8.4
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4c8nkadw1mfn87v47y105z1a5fabsvr-sage-8.4/bin
patching script interpreter paths in /nix/store/j4c8nkadw1mfn87v47y105z1a5fabsvr-sage-8.4
checking for references to /build in /nix/store/j4c8nkadw1mfn87v47y105z1a5fabsvr-sage-8.4...
/nix/store/j4c8nkadw1mfn87v47y105z1a5fabsvr-sage-8.4
```
