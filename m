From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musl: pick upstream fixes and improvements
Date: Tue, 25 Sep 2018 05:17:18 +0000
Message-ID: <47308.c424210033@nixpkgs.nixlore.dev>
In-Reply-To: <47308@nixpkgs.nixlore.dev>
References: <47308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47308#issuecomment-424210033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47308&attempt_id=7b0ebc68-fd44-44df-a3e4-6e7c98aff966)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev
patching script interpreter paths in /nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev
/nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/40cn3a7gkpfia8v2hpw5anga87ya04y8-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3nln9yxc7jh2g5w48hq04g8m8b365kfi-musl-1.1.20-debug
patching script interpreter paths in /nix/store/3nln9yxc7jh2g5w48hq04g8m8b365kfi-musl-1.1.20-debug
checking for references to /build in /nix/store/3nln9yxc7jh2g5w48hq04g8m8b365kfi-musl-1.1.20-debug...
/nix/store/g814scmccnxxwmpy65s3njav75x3h53i-musl-1.1.20
```
