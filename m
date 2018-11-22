From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add missing dependency - openal
Date: Thu, 22 Nov 2018 07:42:40 +0000
Message-ID: <50903.c440940230@nixpkgs.nixlore.dev>
In-Reply-To: <50903@nixpkgs.nixlore.dev>
References: <50903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50903#issuecomment-440940230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50903&attempt_id=84138178-2b8c-475d-b0e5-bbd8340fd232)

Attempted: openarena

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8
shrinking /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8/openarena-0.8.8/oa_ded.i386
shrinking /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8/openarena-0.8.8/oa_ded.x86_64
shrinking /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8/openarena-0.8.8/openarena.i386
shrinking /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8/openarena-0.8.8/openarena.x86_64
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8/bin
patching script interpreter paths in /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8
checking for references to /build in /nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8...
/nix/store/j02121wjc4kxzz02hx77zxrrkmd61fj3-openarena-0.8.8
```
