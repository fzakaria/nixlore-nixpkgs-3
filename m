From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegoptim: 1.4.5 -> 1.4.6
Date: Fri, 20 Apr 2018 11:58:57 +0000
Message-ID: <39229.c383073838@nixpkgs.nixlore.dev>
In-Reply-To: <39229@nixpkgs.nixlore.dev>
References: <39229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39229#issuecomment-383073838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39229&attempt_id=409ff46f-e321-437d-a8c3-86b2ff620ed3)

Attempted: jpegoptim

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -d -m 755 /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/share/man/man1
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -d -m 755 /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/bin
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 jpegoptim.1 /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/share/man/man1/jpegoptim.1
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 755 jpegoptim /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/bin/jpegoptim
post-installation fixup
gzipping man pages under /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6/bin
patching script interpreter paths in /nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6
/nix/store/aa4g795ybzk03igi7rza6zh2d69if022-jpegoptim-1.4.6
```
