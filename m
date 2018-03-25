From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Sun, 25 Mar 2018 23:51:06 +0000
Message-ID: <37813.c376013757@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-376013757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=63125022-47b0-4f1f-9d63-fd280c448abe)

Attempted: spice

Partial log (click to expand)
```
make[2]: Leaving directory '/build/spice-0.14.0'
make[1]: Leaving directory '/build/spice-0.14.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxwl9bzfk160gkcdsa6aas03qpg63vwz-spice-0.14.0
shrinking /nix/store/nxwl9bzfk160gkcdsa6aas03qpg63vwz-spice-0.14.0/lib/libspice-server.so.1.12.4
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxwl9bzfk160gkcdsa6aas03qpg63vwz-spice-0.14.0/lib
patching script interpreter paths in /nix/store/nxwl9bzfk160gkcdsa6aas03qpg63vwz-spice-0.14.0
checking for references to /build in /nix/store/nxwl9bzfk160gkcdsa6aas03qpg63vwz-spice-0.14.0...
```
