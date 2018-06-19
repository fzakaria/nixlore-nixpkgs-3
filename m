From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 2.7.3 -> 2.7.4
Date: Tue, 19 Jun 2018 16:27:20 +0000
Message-ID: <42250.c398461368@nixpkgs.nixlore.dev>
In-Reply-To: <42250@nixpkgs.nixlore.dev>
References: <42250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42250#issuecomment-398461368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42250&attempt_id=438c35de-ef3a-4c99-a22e-3c3fb93873dd)

Attempted: libressl

Partial log (click to expand)
```
gzipping man pages under /nix/store/1k48lilfcbcsq8ia30cyx6x2ird38ghz-libressl-2.7.4-man/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1k48lilfcbcsq8ia30cyx6x2ird38ghz-libressl-2.7.4-man
checking for references to /build in /nix/store/1k48lilfcbcsq8ia30cyx6x2ird38ghz-libressl-2.7.4-man...
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
Moving /nix/store/89mjr18rszw8lxkw6wv87vzzgvxkvis0-libressl-2.7.4-bin/bin/nc to /nix/store/fbmfhrckf72k1s99a4sd4q5j25amq1r8-libressl-2.7.4-nc/bin/nc
rmdir: failed to remove '/nix/store/89mjr18rszw8lxkw6wv87vzzgvxkvis0-libressl-2.7.4-bin/bin': Directory not empty
Moving /nix/store/1k48lilfcbcsq8ia30cyx6x2ird38ghz-libressl-2.7.4-man/share/man/man1/nc.1.gz to /nix/store/fbmfhrckf72k1s99a4sd4q5j25amq1r8-libressl-2.7.4-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/1k48lilfcbcsq8ia30cyx6x2ird38ghz-libressl-2.7.4-man/share/man/man1': Directory not empty
/nix/store/89mjr18rszw8lxkw6wv87vzzgvxkvis0-libressl-2.7.4-bin
```
