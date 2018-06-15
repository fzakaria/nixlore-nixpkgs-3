From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180606 -> 20180611
Date: Fri, 15 Jun 2018 01:36:07 +0000
Message-ID: <42039.c397487620@nixpkgs.nixlore.dev>
In-Reply-To: <42039@nixpkgs.nixlore.dev>
References: <42039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42039#issuecomment-397487620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42039&attempt_id=d0455e5e-731e-42af-95c5-1d0279de1492)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611/bin
patching script interpreter paths in /nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611
/nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/41km32qxaa345jxa71qafp3sr5l02ybn-python-2.7.15/bin/python"
/nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/41km32qxaa345jxa71qafp3sr5l02ybn-python-2.7.15/bin/python"
checking for references to /build in /nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611...
/nix/store/rk3p0qw7ikg2s77paxwi6k80jfbx4q0h-chirp-daily-20180611
```
