From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: 3.3.0 -> 3.3.1
Date: Thu, 26 Apr 2018 13:17:57 +0000
Message-ID: <39548.c384637571@nixpkgs.nixlore.dev>
In-Reply-To: <39548@nixpkgs.nixlore.dev>
References: <39548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39548#issuecomment-384637571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39548&attempt_id=d385954f-db86-4a8f-b759-5f8fddae3989)

Attempted: fastjet

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1/bin'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c fastjet-config '/nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1/bin'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fastjet-3.3.1.drv-0/fastjet-3.3.1'
make[1]: Leaving directory '/private/tmp/nix-build-fastjet-3.3.1.drv-0/fastjet-3.3.1'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1/lib  /nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1/bin
patching script interpreter paths in /nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1
/nix/store/c9p973zp2di93857ra1z90abdh3gq3r5-fastjet-3.3.1/bin/fastjet-config: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
```
