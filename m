From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add epeg
Date: Sat, 05 May 2018 05:31:04 +0000
Message-ID: <39881.c386780950@nixpkgs.nixlore.dev>
In-Reply-To: <39881@nixpkgs.nixlore.dev>
References: <39881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39881#issuecomment-386780950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39881&attempt_id=736cf929-9983-4576-9398-eb5bb649f08a)

Attempted: epeg

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 epeg.pc '/nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-epeg-0.9.1.042.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-epeg-0.9.1.042.drv-0/source'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042/lib  /nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042/bin
patching script interpreter paths in /nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042
/nix/store/9vyq5saahy424r70afvkf8yj8liag795-epeg-0.9.1.042
```
