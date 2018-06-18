From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: make tessdata a fixed output derivation
Date: Mon, 18 Jun 2018 21:42:32 +0000
Message-ID: <41227.c398205132@nixpkgs.nixlore.dev>
In-Reply-To: <41227@nixpkgs.nixlore.dev>
References: <41227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41227#issuecomment-398205132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41227&attempt_id=599bd4f5-e402-44c8-9884-995e1a959cb9)

Attempted: tesseract

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00
shrinking /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00/lib/libtesseract.so.3.0.5
shrinking /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00/bin/tesseract
gzipping man pages under /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00/lib  /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00/bin
patching script interpreter paths in /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00
checking for references to /build in /nix/store/fzn881zha4lyd2myk6acl3fm3nb4pjyx-tesseract-3.05.00...
```
