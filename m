From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [staging-18.09] backport nss, libpng & sqlite updates
Date: Fri, 23 Nov 2018 19:10:15 +0000
Message-ID: <50963.c441305295@nixpkgs.nixlore.dev>
In-Reply-To: <50963@nixpkgs.nixlore.dev>
References: <50963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50963#issuecomment-441305295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50963&attempt_id=93bd9c11-f230-4aa6-b26c-0a3cfdf9ba35)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
Generate a DSA key pair ...
Moving /nix/store/7401k61y5h0xv2hjhbw558nlkv1fwa50-nss-3.40/bin to /nix/store/0fqypgh38jfcl0pmq7ijla71rxpw2ag8-nss-3.40-tools/bin
rmdir: failed to remove '/nix/store/7401k61y5h0xv2hjhbw558nlkv1fwa50-nss-3.40': Directory not empty
Moving /nix/store/0fqypgh38jfcl0pmq7ijla71rxpw2ag8-nss-3.40-tools/bin/nss-config to /nix/store/0acgqc346rdpfnl8fvlgm3ab5ag1wma6-nss-3.40-dev/bin/nss-config
rmdir: failed to remove '/nix/store/0fqypgh38jfcl0pmq7ijla71rxpw2ag8-nss-3.40-tools/bin': Directory not empty
Moving /nix/store/7401k61y5h0xv2hjhbw558nlkv1fwa50-nss-3.40/lib/libcrmf.a to /nix/store/0acgqc346rdpfnl8fvlgm3ab5ag1wma6-nss-3.40-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/7401k61y5h0xv2hjhbw558nlkv1fwa50-nss-3.40/lib': Directory not empty
/nix/store/gra2xmsamdd21av2cvyh721zyynixrsd-libpng-apng-1.6.35
/nix/store/7401k61y5h0xv2hjhbw558nlkv1fwa50-nss-3.40
/nix/store/b5kxyjyabxjfrzha5h5kgxbrw5cavxq6-sqlite-3.25.3-bin
```
