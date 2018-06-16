From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning: 2.1.0 -> 2.1.2
Date: Sat, 16 Jun 2018 19:35:21 +0000
Message-ID: <42109.c397834596@nixpkgs.nixlore.dev>
In-Reply-To: <42109@nixpkgs.nixlore.dev>
References: <42109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42109#issuecomment-397834596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42109&attempt_id=95ca37bb-e0a3-44e7-8eb0-6a42f3e4cec7)

Attempted: lightning

Partial log (click to expand)
```
 /nix/store/6vi2j0q737v63i129x888g81iwmnrj2l-coreutils-8.29/bin/install -c -m 644 lightning.pc '/nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2/lib/pkgconfig'
make[2]: Leaving directory '/build/lightning-2.1.2'
make[1]: Leaving directory '/build/lightning-2.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2
shrinking /nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2/lib/liblightning.so.1.0.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2/lib
patching script interpreter paths in /nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2
checking for references to /build in /nix/store/9w57sl1vgyrg192lvlbdpnlh1svbpq1v-lightning-2.1.2...
```
