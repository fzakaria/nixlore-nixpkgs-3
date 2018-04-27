From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twilight: init at 2018-04-19
Date: Fri, 27 Apr 2018 21:29:02 +0000
Message-ID: <39168.c385099110@nixpkgs.nixlore.dev>
In-Reply-To: <39168@nixpkgs.nixlore.dev>
References: <39168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39168#issuecomment-385099110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39168&attempt_id=607bd411-d05b-466b-8173-3f5a732e4e58)

Attempted: twilight

Partial log (click to expand)
```
g++ main.cpp -o twilight --std=c++0x -g -I. drawfunc.o  -lglut -lGLU -lGL -lX11 -lm -lrt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19
shrinking /nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19/bin/twilight
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19/bin
patching script interpreter paths in /nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19
checking for references to /build in /nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19...
/nix/store/k3s1mnlcnzdmkh2h1k6y6f6mrshbiy82-twilight-2018-04-19
```
