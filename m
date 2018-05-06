From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: init at 0.16.0.4
Date: Sun, 06 May 2018 14:42:55 +0000
Message-ID: <39999.c386884434@nixpkgs.nixlore.dev>
In-Reply-To: <39999@nixpkgs.nixlore.dev>
References: <39999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39999#issuecomment-386884434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39999&attempt_id=a088ceb3-281d-43c9-8b7f-f5c498841d97)

Attempted: particl-core

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 libparticlconsensus.pc '/nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.0.4.drv-0/particl-core-0.16.0.4'
make[1]: Leaving directory '/private/tmp/nix-build-particl-core-0.16.0.4.drv-0/particl-core-0.16.0.4'
post-installation fixup
gzipping man pages under /nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4/lib  /nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4/bin
patching script interpreter paths in /nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4
/nix/store/21vz8yb4478n6yfwpv3kkc7zjk510r8w-particl-core-0.16.0.4
```
