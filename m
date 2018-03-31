From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.3 -> 2.0.4
Date: Sat, 31 Mar 2018 04:18:21 +0000
Message-ID: <38167.c377664659@nixpkgs.nixlore.dev>
In-Reply-To: <38167@nixpkgs.nixlore.dev>
References: <38167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38167#issuecomment-377664659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38167&attempt_id=04aa6218-4d0c-4c80-80f8-44a897609be8)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-pgroonga-2.0.4.drv-0/pgroonga-2.0.4'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4
shrinking /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4/lib/pgroonga.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4/lib  /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4/bin
patching script interpreter paths in /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4
checking for references to /tmp/nix-build-pgroonga-2.0.4.drv-0 in /nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4...
/nix/store/hyp69cvzva8cqx4ra33mdvyi8jwl7lzr-pgroonga-2.0.4
```
