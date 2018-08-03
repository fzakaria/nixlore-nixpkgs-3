From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: use python3Packages
Date: Fri, 03 Aug 2018 14:06:08 +0000
Message-ID: <44401.c410264446@nixpkgs.nixlore.dev>
In-Reply-To: <44401@nixpkgs.nixlore.dev>
References: <44401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44401#issuecomment-410264446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44401&attempt_id=f8e600c8-8132-4498-867c-9b4710dbf6c2)

Attempted: svtplay-dl

Partial log (click to expand)
```
install -m 755 svtplay-dl /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11/bin
install -m 644 svtplay-dl.1 /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11
gzipping man pages under /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11/bin
patching script interpreter paths in /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11
checking for references to /build in /nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11...
/nix/store/lwa676ddmfgdw1280m8rcnwffh33yimg-svtplay-dl-1.9.11
```
