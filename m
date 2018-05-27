From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 16:28:56 +0000
Message-ID: <41118.c392345230@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392345230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=b3adc5a4-542f-4917-b727-2c9697a45f1b)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0
shrinking /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0/bin/version_compare
shrinking /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0/lib/libversion.so.0.0.0
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0/lib  /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0/bin
patching script interpreter paths in /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0
checking for references to /build in /nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0...
/nix/store/2sx0qrwrwynfc0v6cnvhhc1a0375s7y4-libversion-2.6.0
```
