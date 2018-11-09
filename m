From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.14 -> 2.4.15
Date: Fri, 09 Nov 2018 23:46:13 +0000
Message-ID: <50087.c437530468@nixpkgs.nixlore.dev>
In-Reply-To: <50087@nixpkgs.nixlore.dev>
References: <50087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50087#issuecomment-437530468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50087&attempt_id=6783b991-3926-4f32-a3ce-7004d0a895c7)

Attempted: igv

Partial log (click to expand)
```
'readme.txt' -> '/nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15/share/readme.txt'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15/bin
patching script interpreter paths in /nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15
/nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15...
/nix/store/c85mqb6qi200c1falf8glgvj3bb9lva1-igv-2.4.15
```
