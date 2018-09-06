From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genanki: init at 0.6.0
Date: Thu, 06 Sep 2018 16:08:58 +0000
Message-ID: <46140.c419151700@nixpkgs.nixlore.dev>
In-Reply-To: <46140@nixpkgs.nixlore.dev>
References: <46140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46140#issuecomment-419151700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46140&attempt_id=805c7041-2411-465c-bdbc-dc2d19cc1785)

Attempted: python3.pkgs.genanki

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.genanki

Partial log (click to expand)
```
Installing collected packages: genanki
Successfully installed genanki-0.6.0
/build/genanki-0.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vy5a8lw8dqss8cc8b8dv878y1abrjhnr-python3.6-genanki-0.6.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vy5a8lw8dqss8cc8b8dv878y1abrjhnr-python3.6-genanki-0.6.0/lib
patching script interpreter paths in /nix/store/vy5a8lw8dqss8cc8b8dv878y1abrjhnr-python3.6-genanki-0.6.0
checking for references to /build in /nix/store/vy5a8lw8dqss8cc8b8dv878y1abrjhnr-python3.6-genanki-0.6.0...
/nix/store/vy5a8lw8dqss8cc8b8dv878y1abrjhnr-python3.6-genanki-0.6.0
```
