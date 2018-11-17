From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Sat, 17 Nov 2018 13:58:58 +0000
Message-ID: <50496.c439618995@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#issuecomment-439618995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50496&attempt_id=de101945-0e64-45a1-910f-de5af7d187c8)

Attempted: exiv2

Partial log (click to expand)
```
shrinking /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1/bin/path-test
gzipping man pages under /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1/lib  /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1/bin
patching script interpreter paths in /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1
checking for references to /build in /nix/store/w6y690i4rf5cvaabpg8jppbydgv21kml-exiv2-0.27-rc1...
shrinking RPATHs of ELF executables and libraries in /nix/store/c5mvmjvzcnzydl5bmg0p62rl08hx1n9l-exiv2-0.27-rc1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c5mvmjvzcnzydl5bmg0p62rl08hx1n9l-exiv2-0.27-rc1-dev
checking for references to /build in /nix/store/c5mvmjvzcnzydl5bmg0p62rl08hx1n9l-exiv2-0.27-rc1-dev...
```
