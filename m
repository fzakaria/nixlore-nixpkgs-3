From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 19:26:07 +0000
Message-ID: <41352.c393985239@nixpkgs.nixlore.dev>
In-Reply-To: <41352@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#issuecomment-393985239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41352&attempt_id=f563c1b0-155d-437c-ba89-654b18d1964a)

Attempted: dep2nix

Partial log (click to expand)
```
shrinking /nix/store/lhn29ak39xz1f92j85d8l7hacyxqb2gn-dep2nix-0.0.1-bin/bin/dep2nix
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lhn29ak39xz1f92j85d8l7hacyxqb2gn-dep2nix-0.0.1-bin/bin
patching script interpreter paths in /nix/store/lhn29ak39xz1f92j85d8l7hacyxqb2gn-dep2nix-0.0.1-bin
checking for references to /build in /nix/store/lhn29ak39xz1f92j85d8l7hacyxqb2gn-dep2nix-0.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/vhnp2hasflxvv0iqparhvsrz37cr9qjv-dep2nix-0.0.1
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vhnp2hasflxvv0iqparhvsrz37cr9qjv-dep2nix-0.0.1
checking for references to /build in /nix/store/vhnp2hasflxvv0iqparhvsrz37cr9qjv-dep2nix-0.0.1...
/nix/store/lhn29ak39xz1f92j85d8l7hacyxqb2gn-dep2nix-0.0.1-bin
```
