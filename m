From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick: 2.0.1 -> 2.0.2
Date: Thu, 12 Apr 2018 09:45:13 +0000
Message-ID: <38833.c380743463@nixpkgs.nixlore.dev>
In-Reply-To: <38833@nixpkgs.nixlore.dev>
References: <38833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38833#issuecomment-380743463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38833&attempt_id=cf214b3e-3c13-4bbf-a5bc-7aad04c711b1)

Attempted: pick

Partial log (click to expand)
```
  /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c pick '/nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2/bin'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2/share/man/man1'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 pick.1 '/nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-pick-2.0.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2/bin
patching script interpreter paths in /nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2
/nix/store/q584pmz7kf777dv7vrkja58ljrwi9il9-pick-2.0.2
```
