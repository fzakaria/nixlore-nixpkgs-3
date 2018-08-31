From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Fri, 31 Aug 2018 10:22:24 +0000
Message-ID: <45768.c417621715@nixpkgs.nixlore.dev>
In-Reply-To: <45768@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#issuecomment-417621715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45768&attempt_id=bd5969b8-e0d4-4c51-927d-809e2c2ecfdd)

Attempted: perlPackages.TextUnaccent

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vq36axxahdmym0jn140k4lq0rw4kmhpj-perl5.28.0-Text-Unaccent-1.08/lib
patching script interpreter paths in /nix/store/vq36axxahdmym0jn140k4lq0rw4kmhpj-perl5.28.0-Text-Unaccent-1.08
checking for references to /build in /nix/store/vq36axxahdmym0jn140k4lq0rw4kmhpj-perl5.28.0-Text-Unaccent-1.08...
shrinking RPATHs of ELF executables and libraries in /nix/store/6nc64axq6h71lg5n7v2fri12y1fyc9qa-perl5.28.0-Text-Unaccent-1.08-devdoc
gzipping man pages under /nix/store/6nc64axq6h71lg5n7v2fri12y1fyc9qa-perl5.28.0-Text-Unaccent-1.08-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6nc64axq6h71lg5n7v2fri12y1fyc9qa-perl5.28.0-Text-Unaccent-1.08-devdoc
checking for references to /build in /nix/store/6nc64axq6h71lg5n7v2fri12y1fyc9qa-perl5.28.0-Text-Unaccent-1.08-devdoc...
/nix/store/vq36axxahdmym0jn140k4lq0rw4kmhpj-perl5.28.0-Text-Unaccent-1.08
```
