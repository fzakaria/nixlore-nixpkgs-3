From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.0.3 -> 4.0.4
Date: Wed, 21 Feb 2018 18:11:03 +0000
Message-ID: <35279.c367418133@nixpkgs.nixlore.dev>
In-Reply-To: <35279@nixpkgs.nixlore.dev>
References: <35279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35279#issuecomment-367418133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35279&attempt_id=06527d81-8c25-44e3-8ba3-a11a7a45f9b0)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4
shrinking /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4/bin/qbittorrent
gzipping man pages under /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4/bin
patching script interpreter paths in /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4
checking for references to /build in /nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4...
postPatchMkspecs
/nix/store/hx3j849j3dnccycfin3fsahf4rv5vqpa-qbittorrent-4.0.4
```
