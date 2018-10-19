From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Fri, 19 Oct 2018 02:25:52 +0000
Message-ID: <48173.c431224602@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-431224602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=aa1d0cdb-cbe3-4334-a500-968d0d3faf09)

Attempted: valgrind-light

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ddqkxab9hbv37nvbhlaf3d7crgzfykgg-valgrind-3.14.0-man
gzipping man pages under /nix/store/ddqkxab9hbv37nvbhlaf3d7crgzfykgg-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/ddqkxab9hbv37nvbhlaf3d7crgzfykgg-valgrind-3.14.0-man
checking for references to /build in /nix/store/ddqkxab9hbv37nvbhlaf3d7crgzfykgg-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/fhgf1a24i44md80w5sqibyk67haw2q9l-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/fhgf1a24i44md80w5sqibyk67haw2q9l-valgrind-3.14.0-doc
checking for references to /build in /nix/store/fhgf1a24i44md80w5sqibyk67haw2q9l-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/giqmfcfq120nnxddnw4fx6xysfa1pd2p-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/giqmfcfq120nnxddnw4fx6xysfa1pd2p-valgrind-3.14.0-debug
checking for references to /build in /nix/store/giqmfcfq120nnxddnw4fx6xysfa1pd2p-valgrind-3.14.0-debug...
```
