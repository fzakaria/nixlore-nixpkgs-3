From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Fri, 18 May 2018 18:33:57 +0000
Message-ID: <40626.c390294819@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-390294819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=4abdd32e-2dac-4370-8c63-de3a2891f65c)

Attempted: sqlite, sqlite3_analyzer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1
shrinking /nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1/bin/sqlite3_analyzer
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1/bin
patching script interpreter paths in /nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1
checking for references to /build in /nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1...
/nix/store/awas00466lywk0q69ls2fggclaf0lvka-sqlite-3.23.1-bin
/nix/store/1djyqf6ymdgw0db4b8b7wwsjcyflqg17-sqlite3_analyzer-3.23.1
```
