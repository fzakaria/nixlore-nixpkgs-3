From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.0.3 -> 4.0.4
Date: Wed, 21 Feb 2018 18:06:34 +0000
Message-ID: <35279.c367416732@nixpkgs.nixlore.dev>
In-Reply-To: <35279@nixpkgs.nixlore.dev>
References: <35279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35279#issuecomment-367416732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35279&attempt_id=2102a184-2ebe-4a10-993c-c7bac4d7a427)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4
shrinking /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4/bin/qbittorrent
gzipping man pages under /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4/bin
patching script interpreter paths in /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4
checking for references to /build in /nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4...
postPatchMkspecs
/nix/store/jf8q0p7sg7rvs4hc6972kdsns0imsl4r-qbittorrent-4.0.4
```
