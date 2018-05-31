From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Thu, 31 May 2018 03:22:21 +0000
Message-ID: <41271.c393389316@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393389316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=0631ae79-59eb-4402-9cbf-b70d4988ee75)

Attempted: p11-kit

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x0pamvhn5r4r33s9zhzsx3x5dygn0d3h-p11-kit-0.23.11
/nix/store/x0pamvhn5r4r33s9zhzsx3x5dygn0d3h-p11-kit-0.23.11/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x0pamvhn5r4r33s9zhzsx3x5dygn0d3h-p11-kit-0.23.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev
shrinking /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev/bin/p11-kit
shrinking /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev/bin/trust
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev/lib  /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev/bin
patching script interpreter paths in /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev
checking for references to /build in /nix/store/4rzf6y2padkrb70hgpry120a2blp5rwx-p11-kit-0.23.11-dev...
```
