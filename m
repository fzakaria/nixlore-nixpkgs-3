From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12.1 -> 4.13
Date: Thu, 04 Oct 2018 18:48:06 +0000
Message-ID: <47826.c427128998@nixpkgs.nixlore.dev>
In-Reply-To: <47826@nixpkgs.nixlore.dev>
References: <47826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47826#issuecomment-427128998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47826&attempt_id=8e52b058-14b5-4d1b-94b9-9687ee523adc)

Attempted: openscad

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git
shrinking /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git/bin/openscad
gzipping man pages under /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git/bin
patching script interpreter paths in /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git
checking for references to /build in /nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git...
postPatchMkspecs
/nix/store/arsv4rvxs6svfqs63y213kk8cajyj6cz-openscad-2018.04-git
```
