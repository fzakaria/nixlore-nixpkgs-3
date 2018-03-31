From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: patch for musl
Date: Sat, 31 Mar 2018 05:52:40 +0000
Message-ID: <38179.c377668644@nixpkgs.nixlore.dev>
In-Reply-To: <38179@nixpkgs.nixlore.dev>
References: <38179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38179#issuecomment-377668644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38179&attempt_id=f14e5994-2a53-489d-9a93-60ecffd73a6c)

Attempted: powertop

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9/sbin
patching script interpreter paths in /nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9
checking for references to /build in /nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9...
moving /nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9/sbin/* to /nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fm7srrzgj3g13yzs8yyjxbjan02wqwrw-powertop-2.9-man
gzipping man pages under /nix/store/fm7srrzgj3g13yzs8yyjxbjan02wqwrw-powertop-2.9-man/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fm7srrzgj3g13yzs8yyjxbjan02wqwrw-powertop-2.9-man
checking for references to /build in /nix/store/fm7srrzgj3g13yzs8yyjxbjan02wqwrw-powertop-2.9-man...
/nix/store/hn4q9q66ig3g5j49hqzaj2swrqg5aq2b-powertop-2.9
```
