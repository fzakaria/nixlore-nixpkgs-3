From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:36:22 +0000
Message-ID: <36377.c370821702@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370821702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=ae8333cf-fb42-45fd-95c6-a4d6809cef36)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rxj502vqrm296b1in6n306cnmr2sg0mz-SDL2-2.0.7/lib 
patching script interpreter paths in /nix/store/rxj502vqrm296b1in6n306cnmr2sg0mz-SDL2-2.0.7
checking for references to /tmp/nix-build-SDL2-2.0.7.drv-0 in /nix/store/rxj502vqrm296b1in6n306cnmr2sg0mz-SDL2-2.0.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev/lib  /nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev/bin 
patching script interpreter paths in /nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev
/nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-SDL2-2.0.7.drv-0 in /nix/store/1symkq7rq4l5ym69gwi25q7wwcksrbf8-SDL2-2.0.7-dev...
/nix/store/rxj502vqrm296b1in6n306cnmr2sg0mz-SDL2-2.0.7
```
