From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: 13 -> 14
Date: Wed, 14 Nov 2018 18:49:32 +0000
Message-ID: <50358.c438774864@nixpkgs.nixlore.dev>
In-Reply-To: <50358@nixpkgs.nixlore.dev>
References: <50358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50358#issuecomment-438774864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50358&attempt_id=26132471-5a40-415f-8e97-4d90564b3c5f)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/mdyi5fqscazshdg4bag67m568lydiid0-termite-14/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdyi5fqscazshdg4bag67m568lydiid0-termite-14/bin
patching script interpreter paths in /nix/store/mdyi5fqscazshdg4bag67m568lydiid0-termite-14
checking for references to /build in /nix/store/mdyi5fqscazshdg4bag67m568lydiid0-termite-14...
shrinking RPATHs of ELF executables and libraries in /nix/store/rzi58r0jai6ijy1j0g3brivccwc1ha97-termite-14-terminfo
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rzi58r0jai6ijy1j0g3brivccwc1ha97-termite-14-terminfo
checking for references to /build in /nix/store/rzi58r0jai6ijy1j0g3brivccwc1ha97-termite-14-terminfo...
/nix/store/mdyi5fqscazshdg4bag67m568lydiid0-termite-14
```
