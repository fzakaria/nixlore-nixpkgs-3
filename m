From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 18:59:34 +0000
Message-ID: <50246.c437695245@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437695245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=a47cb309-adba-4321-8c3c-f8dd5969cd6c)

Attempted: libredirect

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0
shrinking /nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0/lib/libredirect.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0/lib
patching script interpreter paths in /nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0
checking for references to /build in /nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0...
/nix/store/h1z3mhdvxa44xb6nb7wygpxrgz6ci9hi-libredirect-0
```
