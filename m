From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] youtube-dl: backports
Date: Wed, 31 Oct 2018 13:56:09 +0000
Message-ID: <49523.c434696182@nixpkgs.nixlore.dev>
In-Reply-To: <49523@nixpkgs.nixlore.dev>
References: <49523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49523#issuecomment-434696182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49523&attempt_id=58170da9-ee76-4b1e-a671-a6e5cbd98f5f)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.10.29
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29
gzipping man pages under /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29/lib  /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29/bin
patching script interpreter paths in /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29
checking for references to /build in /nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29...
wrapping `/nix/store/h2cpxac09czjjwiqmgkcvgfw4vx41624-python3.6-youtube-dl-2018.10.29/bin/youtube-dl'...
```
