From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 19:12:59 +0000
Message-ID: <41411.c394184330@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394184330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=92495851-7d6b-4649-85a5-c2e242cdb2de)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1pschzzx5n70dhsv8a27i1b80xq52l91-ghcjs-8.2.0.1-data
checking for references to /build in /nix/store/1pschzzx5n70dhsv8a27i1b80xq52l91-ghcjs-8.2.0.1-data...
building '/nix/store/pdjcail1rc3vcvjpghivcp206sqkhd6r-ghcjs-8.2.0.1.drv'...
unpacking sources
unpacking source archive /nix/store/xq9lhh7rgsnnaagqb8whdfswdzax96pn-configured-ghcjs-src
source root is configured-ghcjs-src
building
/nix/store/81s6y9ja92h9gx0rshnabmw4krgk03c6-ghcjs-8.2.0.1/bin: No such file or directory
builder for '/nix/store/pdjcail1rc3vcvjpghivcp206sqkhd6r-ghcjs-8.2.0.1.drv' failed with exit code 1
error: build of '/nix/store/pdjcail1rc3vcvjpghivcp206sqkhd6r-ghcjs-8.2.0.1.drv' failed
```
