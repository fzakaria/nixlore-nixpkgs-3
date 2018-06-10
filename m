From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphinEmuMaster: 20180430 -> 20180609
Date: Sun, 10 Jun 2018 19:56:58 +0000
Message-ID: <41757.c396077343@nixpkgs.nixlore.dev>
In-Reply-To: <41757@nixpkgs.nixlore.dev>
References: <41757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41757#issuecomment-396077343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41757&attempt_id=f12b12c0-5790-49e1-9a19-082557db9e85)

Attempted: dolphinEmuMaster

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609
shrinking /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609/bin/.dolphin-emu-nogui-wrapped
shrinking /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609/bin/.dolphin-emu-wx-wrapped
gzipping man pages under /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609/bin
patching script interpreter paths in /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609
checking for references to /build in /nix/store/y9c00bjqrcpp6f2v3kblyxwb7vywvwn4-dolphin-emu-20180609...
```
