From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.5 -> 2.0.6
Date: Thu, 17 May 2018 10:10:28 +0000
Message-ID: <40646.c389816599@nixpkgs.nixlore.dev>
In-Reply-To: <40646@nixpkgs.nixlore.dev>
References: <40646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40646#issuecomment-389816599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40646&attempt_id=97489128-2ac4-476c-8c46-971d83129faf)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.6'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6
shrinking /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6/lib/pgroonga.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6/lib  /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6/bin
patching script interpreter paths in /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6
checking for references to /build in /nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6...
/nix/store/3njf8yn6djflnh8nwl4z55nnwzhnnmxc-pgroonga-2.0.6
```
