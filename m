From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3a -> 2.2.4
Date: Fri, 17 Aug 2018 12:45:24 +0000
Message-ID: <45253.c413854039@nixpkgs.nixlore.dev>
In-Reply-To: <45253@nixpkgs.nixlore.dev>
References: <45253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45253#issuecomment-413854039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45253&attempt_id=946ef83d-2f46-4a46-ab86-4a5ff629c1a2)

Attempted: discount

Partial log (click to expand)
```
/nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4/include
#/nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4
shrinking /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4/bin/markdown
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4/lib  /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4/bin
patching script interpreter paths in /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4
checking for references to /build in /nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4...
/nix/store/01jkcg8wxsjlgazwcq302kqc87v4rgrc-discount-2.2.4
```
