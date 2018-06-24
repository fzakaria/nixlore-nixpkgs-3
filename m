From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.2.2 -> 3.3.0
Date: Sun, 24 Jun 2018 07:43:05 +0000
Message-ID: <42501.c399736545@nixpkgs.nixlore.dev>
In-Reply-To: <42501@nixpkgs.nixlore.dev>
References: <42501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42501#issuecomment-399736545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42501&attempt_id=fad3105a-9a92-45b9-9703-4e428027c047)

Attempted: guake

Partial log (click to expand)
```
Wrapping program /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/bin/guake-toggle
Wrapping program /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/lib  /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/bin
patching script interpreter paths in /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0
checking for references to /build in /nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0...
wrapping `/nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/bin/.guake-wrapped'...
wrapping `/nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0/bin/.guake-toggle-wrapped'...
/nix/store/1pywwvzi4djb2mp5vqsh3ad55cxdawi6-guake-3.3.0
```
