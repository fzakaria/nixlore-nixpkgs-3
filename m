From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add support for CHM, ZIP and markdown files
Date: Wed, 07 Mar 2018 02:17:49 +0000
Message-ID: <36324.c370999183@nixpkgs.nixlore.dev>
In-Reply-To: <36324@nixpkgs.nixlore.dev>
References: <36324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36324#issuecomment-370999183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36324&attempt_id=cc02579c-a832-45f1-b7fe-90753ed0a045)

Partial log (click to expand)
```
shrinking /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/lib/qt-5.10/plugins/okular/generators/okularGenerator_poppler.so
shrinking /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/lib/qt-5.10/plugins/okularpart.so
shrinking /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/lib/libOkular5Core.so.8.0.0
gzipping man pages under /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/lib  /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2/bin
patching script interpreter paths in /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2
checking for references to /build in /nix/store/9q9gmli46cy55a0bsdy26cd3mafff7k0-okular-17.12.2...
postPatchMkspecs
postPatchMkspecs
```
