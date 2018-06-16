From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libressl
Date: Sat, 16 Jun 2018 00:24:51 +0000
Message-ID: <42081.c397772363@nixpkgs.nixlore.dev>
In-Reply-To: <42081@nixpkgs.nixlore.dev>
References: <42081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42081#issuecomment-397772363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42081&attempt_id=97bb968d-7aac-40a8-b199-60e1bbde96b0)

Attempted: libressl_2_6, libressl_2_7

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i2whgzigrznfpdh3j1b4isyzq5ar9mfr-libressl-2.7.4-man
checking for references to /build in /nix/store/i2whgzigrznfpdh3j1b4isyzq5ar9mfr-libressl-2.7.4-man...
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
Moving /nix/store/2sj5bh1lwzls0vc31v2fhxaw648n0i9v-libressl-2.7.4-bin/bin/nc to /nix/store/b7s2kahz7zzm1qvaxxfxb3a5lxf00sv4-libressl-2.7.4-nc/bin/nc
rmdir: failed to remove '/nix/store/2sj5bh1lwzls0vc31v2fhxaw648n0i9v-libressl-2.7.4-bin/bin': Directory not empty
Moving /nix/store/i2whgzigrznfpdh3j1b4isyzq5ar9mfr-libressl-2.7.4-man/share/man/man1/nc.1.gz to /nix/store/b7s2kahz7zzm1qvaxxfxb3a5lxf00sv4-libressl-2.7.4-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/i2whgzigrznfpdh3j1b4isyzq5ar9mfr-libressl-2.7.4-man/share/man/man1': Directory not empty
/nix/store/mwlvyfcsvsk7zkn8zsp0adnliqd88ix5-libressl-2.6.5-bin
/nix/store/2sj5bh1lwzls0vc31v2fhxaw648n0i9v-libressl-2.7.4-bin
```
