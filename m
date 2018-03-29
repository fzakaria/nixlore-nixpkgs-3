From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Thu, 29 Mar 2018 19:13:57 +0000
Message-ID: <38063.c377342243@nixpkgs.nixlore.dev>
In-Reply-To: <38063@nixpkgs.nixlore.dev>
References: <38063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38063#issuecomment-377342243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38063&attempt_id=1917c8b6-4276-4518-9eb2-e66173750ab9)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lm29qmazpjjlsd9hcirkmnkivray2b9p-phonon-qt5-4.10.0/lib
patching script interpreter paths in /nix/store/lm29qmazpjjlsd9hcirkmnkivray2b9p-phonon-qt5-4.10.0
checking for references to /build in /nix/store/lm29qmazpjjlsd9hcirkmnkivray2b9p-phonon-qt5-4.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/75rri05xxfi7yicnnjhv2irbn8m4mk5m-phonon-qt5-4.10.0-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/75rri05xxfi7yicnnjhv2irbn8m4mk5m-phonon-qt5-4.10.0-dev/lib
patching script interpreter paths in /nix/store/75rri05xxfi7yicnnjhv2irbn8m4mk5m-phonon-qt5-4.10.0-dev
checking for references to /build in /nix/store/75rri05xxfi7yicnnjhv2irbn8m4mk5m-phonon-qt5-4.10.0-dev...
postPatchMkspecs
```
