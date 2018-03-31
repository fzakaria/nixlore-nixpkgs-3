From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.3 -> 2.0.4
Date: Sat, 31 Mar 2018 04:18:49 +0000
Message-ID: <38167.c377664683@nixpkgs.nixlore.dev>
In-Reply-To: <38167@nixpkgs.nixlore.dev>
References: <38167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38167#issuecomment-377664683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38167&attempt_id=b4c8f886-8da8-446c-83ed-02c095bd8a13)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.4'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4
shrinking /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4/lib/pgroonga.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4/lib  /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4/bin
patching script interpreter paths in /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4
checking for references to /build in /nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4...
/nix/store/rgwx01b1s5k4qahfd1x3z2h9zb3k6911-pgroonga-2.0.4
```
