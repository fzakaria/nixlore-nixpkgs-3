From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.8.2 -> 1.8.3
Date: Sun, 30 Sep 2018 03:05:08 +0000
Message-ID: <47547.c425690464@nixpkgs.nixlore.dev>
In-Reply-To: <47547@nixpkgs.nixlore.dev>
References: <47547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47547#issuecomment-425690464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47547&attempt_id=9d468362-e36c-46bc-8476-d76814ef0107)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9jahmqrr2dx3x7fn52hll3bgsy51rv4-lz4-1.8.3/lib  /nix/store/l9jahmqrr2dx3x7fn52hll3bgsy51rv4-lz4-1.8.3/bin
patching script interpreter paths in /nix/store/l9jahmqrr2dx3x7fn52hll3bgsy51rv4-lz4-1.8.3
checking for references to /build in /nix/store/l9jahmqrr2dx3x7fn52hll3bgsy51rv4-lz4-1.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/pzz2vc0kg7k97465hgvviycnkm582a4q-lz4-1.8.3-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzz2vc0kg7k97465hgvviycnkm582a4q-lz4-1.8.3-dev/lib
patching script interpreter paths in /nix/store/pzz2vc0kg7k97465hgvviycnkm582a4q-lz4-1.8.3-dev
checking for references to /build in /nix/store/pzz2vc0kg7k97465hgvviycnkm582a4q-lz4-1.8.3-dev...
/nix/store/l9jahmqrr2dx3x7fn52hll3bgsy51rv4-lz4-1.8.3
```
