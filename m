From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: apply CVE-2018-10289 patch
Date: Sun, 10 Jun 2018 17:26:50 +0000
Message-ID: <41802.c396066422@nixpkgs.nixlore.dev>
In-Reply-To: <41802@nixpkgs.nixlore.dev>
References: <41802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41802#issuecomment-396066422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41802&attempt_id=a708aacc-cbde-4d34-9a88-bf14aee43866)

Attempted: mupdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wkw17h2i0bixisr0436d43y0h1bb0y84-mupdf-1.13.0-man
gzipping man pages under /nix/store/wkw17h2i0bixisr0436d43y0h1bb0y84-mupdf-1.13.0-man/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wkw17h2i0bixisr0436d43y0h1bb0y84-mupdf-1.13.0-man
checking for references to /build in /nix/store/wkw17h2i0bixisr0436d43y0h1bb0y84-mupdf-1.13.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/q90yfq85j8slfvm607ihkpxg2ilqpqlb-mupdf-1.13.0-doc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q90yfq85j8slfvm607ihkpxg2ilqpqlb-mupdf-1.13.0-doc
checking for references to /build in /nix/store/q90yfq85j8slfvm607ihkpxg2ilqpqlb-mupdf-1.13.0-doc...
/nix/store/imszvvndwm0j41i0gfq2b0zr7w3pzc62-mupdf-1.13.0-bin
```
