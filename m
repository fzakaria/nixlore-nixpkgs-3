From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: fix window icon and themes
Date: Fri, 16 Nov 2018 09:49:15 +0000
Message-ID: <50404.c439339674@nixpkgs.nixlore.dev>
In-Reply-To: <50404@nixpkgs.nixlore.dev>
References: <50404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50404#issuecomment-439339674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50404&attempt_id=c802005b-2535-4950-ab0e-15e067240269)

Attempted: nixnote2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2
shrinking /nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2/bin/nixnote2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2/bin
patching script interpreter paths in /nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2
checking for references to /build in /nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/1n81w8sppqipfq96kpqk899dxcxrg3gm-nixnote2-2.0.2
```
