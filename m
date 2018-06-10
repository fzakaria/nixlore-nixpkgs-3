From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: apply CVE-2018-10289 patch
Date: Sun, 10 Jun 2018 17:27:08 +0000
Message-ID: <41802.c396066445@nixpkgs.nixlore.dev>
In-Reply-To: <41802@nixpkgs.nixlore.dev>
References: <41802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41802#issuecomment-396066445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41802&attempt_id=6dd2e7ff-21fd-4073-a54a-ffe7895f6f35)

Attempted: mupdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/74a59pass9s3jrhadmgk9hzka5i5wk7b-mupdf-1.13.0-man
gzipping man pages under /nix/store/74a59pass9s3jrhadmgk9hzka5i5wk7b-mupdf-1.13.0-man/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/74a59pass9s3jrhadmgk9hzka5i5wk7b-mupdf-1.13.0-man
checking for references to /build in /nix/store/74a59pass9s3jrhadmgk9hzka5i5wk7b-mupdf-1.13.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/n83gh5sn6lla5cs59blphax1x0fq48rv-mupdf-1.13.0-doc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n83gh5sn6lla5cs59blphax1x0fq48rv-mupdf-1.13.0-doc
checking for references to /build in /nix/store/n83gh5sn6lla5cs59blphax1x0fq48rv-mupdf-1.13.0-doc...
/nix/store/aqdmwk76s7ikj31gn8z6mlmaifm3ac1y-mupdf-1.13.0-bin
```
