From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc_pre: 1.1pre15 -> 1.1pre16
Date: Tue, 12 Jun 2018 19:44:51 +0000
Message-ID: <41897.c396710167@nixpkgs.nixlore.dev>
In-Reply-To: <41897@nixpkgs.nixlore.dev>
References: <41897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41897#issuecomment-396710167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41897&attempt_id=b59a6f84-8c60-4aa2-9571-cfcf7d3103e9)

Attempted: tinc_pre

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6dr77hahcl00myf7vwdzi8dzn7m6j99v-tinc-1.1pre16-man
gzipping man pages under /nix/store/6dr77hahcl00myf7vwdzi8dzn7m6j99v-tinc-1.1pre16-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6dr77hahcl00myf7vwdzi8dzn7m6j99v-tinc-1.1pre16-man
checking for references to /build in /nix/store/6dr77hahcl00myf7vwdzi8dzn7m6j99v-tinc-1.1pre16-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/67bsylnak0vykrskng11pgrgrngyhsqs-tinc-1.1pre16-info
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/67bsylnak0vykrskng11pgrgrngyhsqs-tinc-1.1pre16-info
checking for references to /build in /nix/store/67bsylnak0vykrskng11pgrgrngyhsqs-tinc-1.1pre16-info...
/nix/store/5n745cwz9g616khwmsfv2s4yq3jbys2s-tinc-1.1pre16
```
