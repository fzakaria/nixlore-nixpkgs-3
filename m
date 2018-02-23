From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: apply patch for CVE-2018-6544
Date: Fri, 23 Feb 2018 19:12:32 +0000
Message-ID: <35414.c368109886@nixpkgs.nixlore.dev>
In-Reply-To: <35414@nixpkgs.nixlore.dev>
References: <35414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35414#issuecomment-368109886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35414&attempt_id=d6737e8c-fec0-4d66-9015-a070efb8a858)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/5iavrh01ff6n627pc248zvc3wn9hlh9r-mupdf-1.12.0-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2q0sjridrks9zm676gnr8fan8m0vfdq-mupdf-1.12.0/lib
patching script interpreter paths in /nix/store/j2q0sjridrks9zm676gnr8fan8m0vfdq-mupdf-1.12.0
gzipping man pages under /nix/store/vprjza277rswm0b20l22yiqvmyi1fyis-mupdf-1.12.0-man/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vprjza277rswm0b20l22yiqvmyi1fyis-mupdf-1.12.0-man
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rhyy1f7s9j5a37lx7a8xvmkx33mzzh1q-mupdf-1.12.0-doc
/nix/store/r629k3d482l4j6kik6xqam42krw6s875-mupdf-1.12.0-bin
```
