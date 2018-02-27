From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffcall: 2.0 -> 2.1
Date: Tue, 27 Feb 2018 05:29:30 +0000
Message-ID: <35764.c368752344@nixpkgs.nixlore.dev>
In-Reply-To: <35764@nixpkgs.nixlore.dev>
References: <35764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35764#issuecomment-368752344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35764&attempt_id=07485746-af90-49ec-90e5-d8ff9b2770a8)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jkn5imhqb8wpszbgq0v0162ggay6yhn2-libffcall-2.1-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jkn5imhqb8wpszbgq0v0162ggay6yhn2-libffcall-2.1-doc
checking for references to /tmp/nix-build-libffcall-2.1.drv-0 in /nix/store/jkn5imhqb8wpszbgq0v0162ggay6yhn2-libffcall-2.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/893z8iyjn738ybb0rirhjjyr3rdkgjdb-libffcall-2.1-man
gzipping man pages under /nix/store/893z8iyjn738ybb0rirhjjyr3rdkgjdb-libffcall-2.1-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/893z8iyjn738ybb0rirhjjyr3rdkgjdb-libffcall-2.1-man
checking for references to /tmp/nix-build-libffcall-2.1.drv-0 in /nix/store/893z8iyjn738ybb0rirhjjyr3rdkgjdb-libffcall-2.1-man...
/nix/store/3al1x63bcpba04rn27rxqwsic4jggqhw-libffcall-2.1-dev
```
