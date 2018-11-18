From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.qtconsole: 4.4.2 -> 4.4.3
Date: Sun, 18 Nov 2018 21:07:19 +0000
Message-ID: <50590.c439725917@nixpkgs.nixlore.dev>
In-Reply-To: <50590@nixpkgs.nixlore.dev>
References: <50590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50590#issuecomment-439725917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50590&attempt_id=57cd7c7d-c81d-41da-8e10-2f3e6f321a71)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3/lib  /nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3/bin
patching script interpreter paths in /nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3
checking for references to /build in /nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3...
wrapping `/nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3/bin/jupyter-qtconsole'...
postPatchMkspecs
/nix/store/nspbj91ywwfz9rjmsz9pnslyzdid961p-python3.6-qtconsole-4.4.3
```
