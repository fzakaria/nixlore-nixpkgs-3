From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: init at 2.0.10
Date: Sun, 26 Aug 2018 19:42:49 +0000
Message-ID: <41920.c416064889@nixpkgs.nixlore.dev>
In-Reply-To: <41920@nixpkgs.nixlore.dev>
References: <41920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41920#issuecomment-416064889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41920&attempt_id=3efef40e-ffdd-45a9-a805-8b3a16605182)

Attempted: drawpile

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11
shrinking /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11/bin/drawpile-srv
shrinking /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11/bin/drawpile-2.0.11
gzipping man pages under /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11/bin
patching script interpreter paths in /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11
checking for references to /build in /nix/store/6lbkgiqy69rlxqyvjawacqsjvd8r1n6b-drawpile-2.0.11...
postPatchMkspecs
```
