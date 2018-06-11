From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtop: fix darwin build
Date: Mon, 11 Jun 2018 10:31:06 +0000
Message-ID: <41827.c396198124@nixpkgs.nixlore.dev>
In-Reply-To: <41827@nixpkgs.nixlore.dev>
References: <41827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41827#issuecomment-396198124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41827&attempt_id=b207f134-cd43-443a-96db-4e2f770d7d5b)

Attempted: libgtop

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-libgtop-2.38.0.drv-0/libgtop-2.38.0'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Removing /nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0/share/gtk-doc
rmdir: failed to remove '/nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0/share': Directory not empty
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0/lib  /nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0/bin
patching script interpreter paths in /nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0
/nix/store/7i1zg08352sw65ivba0c8gfyg9ia31ic-libgtop-2.38.0
```
