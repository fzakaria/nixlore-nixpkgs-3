From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: 4.64 -> 4.65
Date: Thu, 08 Mar 2018 18:39:49 +0000
Message-ID: <36549.c371582041@nixpkgs.nixlore.dev>
In-Reply-To: <36549@nixpkgs.nixlore.dev>
References: <36549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36549#issuecomment-371582041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36549&attempt_id=867ec2a3-2868-435c-9cf4-6c64b04cf1ae)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-glpk-4.65.drv-0/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65
shrinking /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65/bin/glpsol
shrinking /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65/lib/libglpk.so.40.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65/lib  /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65/bin 
patching script interpreter paths in /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65
checking for references to /tmp/nix-build-glpk-4.65.drv-0 in /nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65...
/nix/store/ra315prmwpsflq6fwq5glpxq0zqa1v3y-glpk-4.65
```
