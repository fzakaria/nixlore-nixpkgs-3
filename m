From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 22:00:33 +0000
Message-ID: <41902.c396748613@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396748613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=eb8239db-a20b-47ba-92f7-ad038bfad916)

Attempted: SDL2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xm67jqkml10j2c5lylyyhr8rvhxj63l0-SDL2-2.0.8/lib
patching script interpreter paths in /nix/store/xm67jqkml10j2c5lylyyhr8rvhxj63l0-SDL2-2.0.8
checking for references to /build in /nix/store/xm67jqkml10j2c5lylyyhr8rvhxj63l0-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev/lib  /nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev
/nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vr516z6djflb1fc9dhd616bv2a46nzxs-SDL2-2.0.8-dev...
/nix/store/xm67jqkml10j2c5lylyyhr8rvhxj63l0-SDL2-2.0.8
```
