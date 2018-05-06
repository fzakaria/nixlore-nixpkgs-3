From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todiff: 0.4.0 -> 0.5.0
Date: Sun, 06 May 2018 20:36:11 +0000
Message-ID: <40045.c386911215@nixpkgs.nixlore.dev>
In-Reply-To: <40045@nixpkgs.nixlore.dev>
References: <40045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40045#issuecomment-386911215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40045&attempt_id=5fc59330-dab0-4d9b-a636-d70548aab535)

Attempted: todiff

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0
shrinking /nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0/bin/todiff
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0/bin
patching script interpreter paths in /nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0
checking for references to /build in /nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0...
/nix/store/w8vwpvnwj0dhklcq88mm1pim99x79rnx-todiff-0.5.0
```
