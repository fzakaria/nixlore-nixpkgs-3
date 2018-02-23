From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: apply patch for CVE-2018-6544
Date: Fri, 23 Feb 2018 19:15:39 +0000
Message-ID: <35414.c368110756@nixpkgs.nixlore.dev>
In-Reply-To: <35414@nixpkgs.nixlore.dev>
References: <35414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35414#issuecomment-368110756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35414&attempt_id=b185fe59-d896-47df-bed6-a345b9ed989e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vn1d7flvd4n6n018f0xfzj4q5lm22f41-mupdf-1.12.0-man
gzipping man pages under /nix/store/vn1d7flvd4n6n018f0xfzj4q5lm22f41-mupdf-1.12.0-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vn1d7flvd4n6n018f0xfzj4q5lm22f41-mupdf-1.12.0-man
checking for references to /tmp/nix-build-mupdf-1.12.0.drv-0 in /nix/store/vn1d7flvd4n6n018f0xfzj4q5lm22f41-mupdf-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/vn2wsfl0pszl0zbl0y507avb8f0kngc3-mupdf-1.12.0-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vn2wsfl0pszl0zbl0y507avb8f0kngc3-mupdf-1.12.0-doc
checking for references to /tmp/nix-build-mupdf-1.12.0.drv-0 in /nix/store/vn2wsfl0pszl0zbl0y507avb8f0kngc3-mupdf-1.12.0-doc...
/nix/store/7sd1di95qckvjfnhb2g85bzxank54000-mupdf-1.12.0-bin
```
