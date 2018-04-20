From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deriving compat was unneeded and prohibitive
Date: Fri, 20 Apr 2018 18:10:21 +0000
Message-ID: <39269.c383178439@nixpkgs.nixlore.dev>
In-Reply-To: <39269@nixpkgs.nixlore.dev>
References: <39269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39269#issuecomment-383178439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39269&attempt_id=5b452104-e210-4e4f-8080-0b1f8749a095)

Attempted: haskell.packages.ghc841.deriving-compat

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3m8p740j7rsvhw68ibff0ci8zwzgz7js-deriving-compat-0.4.1/lib
patching script interpreter paths in /nix/store/3m8p740j7rsvhw68ibff0ci8zwzgz7js-deriving-compat-0.4.1
checking for references to /build in /nix/store/3m8p740j7rsvhw68ibff0ci8zwzgz7js-deriving-compat-0.4.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/pyxk6x6qn1q9j53rz63c8rm6rd523hg3-deriving-compat-0.4.1-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pyxk6x6qn1q9j53rz63c8rm6rd523hg3-deriving-compat-0.4.1-doc
checking for references to /build in /nix/store/pyxk6x6qn1q9j53rz63c8rm6rd523hg3-deriving-compat-0.4.1-doc...
/nix/store/3m8p740j7rsvhw68ibff0ci8zwzgz7js-deriving-compat-0.4.1
```
