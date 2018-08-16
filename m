From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.3 -> 6.2.4
Date: Thu, 16 Aug 2018 20:39:27 +0000
Message-ID: <45148.c413677405@nixpkgs.nixlore.dev>
In-Reply-To: <45148@nixpkgs.nixlore.dev>
References: <45148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45148#issuecomment-413677405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45148&attempt_id=4f6d8413-57e8-45c6-b1db-62b225e28c7b)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4
shrinking /nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4/bin/.seafile-applet-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4/bin
patching script interpreter paths in /nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4
checking for references to /build in /nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/db0hlxawlgsynayfspq2mi5chb68z1ny-seafile-client-6.2.4
```
