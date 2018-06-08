From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.19 -> 0.7.21
Date: Fri, 08 Jun 2018 08:34:07 +0000
Message-ID: <41662.c395690569@nixpkgs.nixlore.dev>
In-Reply-To: <41662@nixpkgs.nixlore.dev>
References: <41662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41662#issuecomment-395690569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41662&attempt_id=1e9438b0-46f1-4098-a994-bdb34454f2ba)

Attempted: pynac

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21
shrinking /nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21/lib/libpynac.so.18.2.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21/lib
patching script interpreter paths in /nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21
checking for references to /build in /nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21...
/nix/store/883yhmfc1k4vz1dd37l73v7clvnyaa3v-pynac-0.7.21
```
