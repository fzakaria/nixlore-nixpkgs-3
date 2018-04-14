From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sat, 14 Apr 2018 08:46:52 +0000
Message-ID: <38794.c381314249@nixpkgs.nixlore.dev>
In-Reply-To: <38794@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#issuecomment-381314249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38794&attempt_id=310083a8-ca43-48e0-a325-325af786cad8)

Attempted: brial

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3
shrinking /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3/lib/libbrial_groebner.so.3.0.1
shrinking /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3/lib/libbrial.so.3.0.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3/lib
patching script interpreter paths in /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3
checking for references to /build in /nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3...
/nix/store/g86mkdsfdcn72niwy2fb6p9f0rycsnpz-brial-1.2.3
```
