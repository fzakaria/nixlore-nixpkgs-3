From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin: don't include cf-private in framework dependencies
Date: Mon, 05 Nov 2018 13:36:08 +0000
Message-ID: <49768.c435875478@nixpkgs.nixlore.dev>
In-Reply-To: <49768@nixpkgs.nixlore.dev>
References: <49768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49768#issuecomment-435875478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49768&attempt_id=6d595bce-329a-4962-9e5e-c8917bb1b9b0)

Attempted: SDL, SDL2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1706f3s31i1m72xycjg4lnjvwh10l2a2-SDL2-2.0.8
checking for references to /build in /nix/store/1706f3s31i1m72xycjg4lnjvwh10l2a2-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev/lib  /nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev
/nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5w0jysabsm92jbr93d2a0a4zv8amwp1h-SDL2-2.0.8-dev...
/nix/store/ldqanhma1j9i73vscxif35hzgq2lk9k6-SDL-1.2.15
/nix/store/1706f3s31i1m72xycjg4lnjvwh10l2a2-SDL2-2.0.8
```
