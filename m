From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.flask-cors: 3.0.6 -> 3.0.7
Date: Sun, 18 Nov 2018 23:57:58 +0000
Message-ID: <50632.c439738029@nixpkgs.nixlore.dev>
In-Reply-To: <50632@nixpkgs.nixlore.dev>
References: <50632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50632#issuecomment-439738029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50632&attempt_id=6bf6fa93-2c83-4f4e-b5ec-c34eb678fd61)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2/lib  /nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2/bin
patching script interpreter paths in /nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2
checking for references to /build in /nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2...
wrapping `/nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2/bin/flexget-headless'...
wrapping `/nix/store/z91akv63z1ggwh1sncdim6hlfk73if1l-FlexGet-2.16.2/bin/flexget'...
pytestcachePhase
```
