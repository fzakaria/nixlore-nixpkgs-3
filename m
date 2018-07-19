From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: Fix build
Date: Thu, 19 Jul 2018 18:14:20 +0000
Message-ID: <43824.c406367687@nixpkgs.nixlore.dev>
In-Reply-To: <43824@nixpkgs.nixlore.dev>
References: <43824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43824#issuecomment-406367687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43824&attempt_id=f3e41798-3ca1-434b-9e44-ddcd40fbe64a)

Attempted: haskellPackages.hnix

Partial log (click to expand)
```
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84c09v13m1x0l430nv4v84r8xymp7cib-hnix-0.5.1/lib  /nix/store/84c09v13m1x0l430nv4v84r8xymp7cib-hnix-0.5.1/bin
patching script interpreter paths in /nix/store/84c09v13m1x0l430nv4v84r8xymp7cib-hnix-0.5.1
checking for references to /build in /nix/store/84c09v13m1x0l430nv4v84r8xymp7cib-hnix-0.5.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/8k0fbd5cpq55pmflgvvrmkjjp6li81lf-hnix-0.5.1-doc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8k0fbd5cpq55pmflgvvrmkjjp6li81lf-hnix-0.5.1-doc
checking for references to /build in /nix/store/8k0fbd5cpq55pmflgvvrmkjjp6li81lf-hnix-0.5.1-doc...
/nix/store/84c09v13m1x0l430nv4v84r8xymp7cib-hnix-0.5.1
```
