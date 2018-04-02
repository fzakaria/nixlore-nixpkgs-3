From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.37 -> 6.0.38
Date: Mon, 02 Apr 2018 16:03:50 +0000
Message-ID: <38335.c377964183@nixpkgs.nixlore.dev>
In-Reply-To: <38335@nixpkgs.nixlore.dev>
References: <38335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38335#issuecomment-377964183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38335&attempt_id=d6a3aeff-55af-4085-84d5-f59a23747b50)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38
shrinking /nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38/bin/praat
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38/bin
patching script interpreter paths in /nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38
checking for references to /build in /nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38...
/nix/store/c60kbfjw35finx07d460zkziivvjiwzy-praat-6.0.38
```
