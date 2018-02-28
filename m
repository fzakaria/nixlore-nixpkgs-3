From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.5.0 -> 1.6.0
Date: Wed, 28 Feb 2018 08:27:44 +0000
Message-ID: <35936.c369158354@nixpkgs.nixlore.dev>
In-Reply-To: <35936@nixpkgs.nixlore.dev>
References: <35936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35936#issuecomment-369158354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35936&attempt_id=a55e8140-8116-4baa-b151-1bb4154aac00)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0
shrinking /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0/bin/openfortivpn
gzipping man pages under /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0/bin
patching script interpreter paths in /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0
checking for references to /build in /nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0...
/nix/store/0ilqlkz74j5l7jsyd1cga920ylalvhp6-openfortivpn-1.6.0
```
