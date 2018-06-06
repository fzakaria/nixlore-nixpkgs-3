From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.20.1 -> 1.20.3
Date: Wed, 06 Jun 2018 08:38:51 +0000
Message-ID: <41548.c394989776@nixpkgs.nixlore.dev>
In-Reply-To: <41548@nixpkgs.nixlore.dev>
References: <41548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41548#issuecomment-394989776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41548&attempt_id=2adb7145-a6e8-4436-bbc7-208874533bea)

Attempted: mate.mate-desktop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3
shrinking /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/bin/.mate-color-select-wrapped
shrinking /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/bin/.mate-about-wrapped
shrinking /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/lib/libmate-desktop-2.so.17.1.4
gzipping man pages under /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/lib  /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3/bin
patching script interpreter paths in /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3
checking for references to /build in /nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3...
/nix/store/9hr5p8vclfpky6bjivpnmil4jychly7f-mate-desktop-1.20.3
```
