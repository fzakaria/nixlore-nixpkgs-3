From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.22 -> 9.24 (security)
Date: Tue, 04 Sep 2018 16:40:49 +0000
Message-ID: <46047.c418436795@nixpkgs.nixlore.dev>
In-Reply-To: <46047@nixpkgs.nixlore.dev>
References: <46047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46047#issuecomment-418436795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46047&attempt_id=092a5b4d-9e2f-4da2-96f0-e6eb0bf16a9d)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/78dr9xazy46mrznw9xvmp3vz9jcfwaan-ghostscript-9.24-man
gzipping man pages under /nix/store/78dr9xazy46mrznw9xvmp3vz9jcfwaan-ghostscript-9.24-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/78dr9xazy46mrznw9xvmp3vz9jcfwaan-ghostscript-9.24-man
checking for references to /build in /nix/store/78dr9xazy46mrznw9xvmp3vz9jcfwaan-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/v2kvmwh2x90mfp5qzqb1lmnh3ak9sr1j-ghostscript-9.24-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v2kvmwh2x90mfp5qzqb1lmnh3ak9sr1j-ghostscript-9.24-doc
checking for references to /build in /nix/store/v2kvmwh2x90mfp5qzqb1lmnh3ak9sr1j-ghostscript-9.24-doc...
/nix/store/cnv776c252mbj5l44qglvb22323ib3y4-ghostscript-9.24
```
