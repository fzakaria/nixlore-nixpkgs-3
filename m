From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libltc: 1.1.4 -> 1.3.0
Date: Tue, 27 Feb 2018 05:48:35 +0000
Message-ID: <35782.c368755313@nixpkgs.nixlore.dev>
In-Reply-To: <35782@nixpkgs.nixlore.dev>
References: <35782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35782#issuecomment-368755313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35782&attempt_id=75999314-889d-48b8-92fd-c87b58197cae)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libltc-1.3.0.drv-0/libltc-1.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0
shrinking /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0/lib/libltc.so.11.0.5
gzipping man pages under /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0/lib 
patching script interpreter paths in /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0
checking for references to /tmp/nix-build-libltc-1.3.0.drv-0 in /nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0...
/nix/store/wcvgcfp7naydayalzwgq7ivwqrclyrgh-libltc-1.3.0
```
