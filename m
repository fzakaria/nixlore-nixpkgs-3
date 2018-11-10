From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.12.0 -> 3.12.1
Date: Sat, 10 Nov 2018 06:43:13 +0000
Message-ID: <50131.c437562879@nixpkgs.nixlore.dev>
In-Reply-To: <50131@nixpkgs.nixlore.dev>
References: <50131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50131#issuecomment-437562879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50131&attempt_id=7b167b1b-8559-45ee-99e0-9262397b5e41)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1
shrinking /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1/lib/libfacter.so.3.12.1
shrinking /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1/bin/facter
gzipping man pages under /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1/lib  /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1/bin
patching script interpreter paths in /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1
checking for references to /build in /nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1...
/nix/store/llm71srqg8pz0215php5wfl8b6vn9dgg-facter-3.12.1
```
