From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 29 Jul 2018 19:45:49 +0000
Message-ID: <43160.c408700930@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-408700930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=d0f115c2-af64-477a-a65e-5b8756e4ea83)

Attempted: paprefs, pulseaudio

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0/bin/paprefs
shrinking RPATHs of ELF executables and libraries in /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0
shrinking /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0/bin/.paprefs-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0/bin
patching script interpreter paths in /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0
checking for references to /build in /nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0...
/nix/store/a15sl212g4yzsh5b0a0ha7sikx8c18q4-paprefs-1.0
/nix/store/zkikia242ksv6xg8llzri3ly1flr25nf-pulseaudio-12.2
```
