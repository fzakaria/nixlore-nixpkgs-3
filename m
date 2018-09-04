From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 20:11:57 +0000
Message-ID: <45970.c418502095@nixpkgs.nixlore.dev>
In-Reply-To: <45970@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#issuecomment-418502095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45970&attempt_id=5e4ee627-b878-4fbd-8ca5-465f9cb600dc)

Attempted: skawarePackages.nsss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m57dyj9gvjy40n1lmkav2ixk0xmbrgi1-nsss-0.0.1.0-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m57dyj9gvjy40n1lmkav2ixk0xmbrgi1-nsss-0.0.1.0-doc
checking for references to /build in /nix/store/m57dyj9gvjy40n1lmkav2ixk0xmbrgi1-nsss-0.0.1.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/8qdjk2q3xnv8krv5533r5r261ngg9ksk-nsss-0.0.1.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8qdjk2q3xnv8krv5533r5r261ngg9ksk-nsss-0.0.1.0
checking for references to /build in /nix/store/8qdjk2q3xnv8krv5533r5r261ngg9ksk-nsss-0.0.1.0...
Checking for remaining source files
/nix/store/wfwr9xs6hyibphj0g4rbpx6ckz92lvz9-nsss-0.0.1.0-bin
```
