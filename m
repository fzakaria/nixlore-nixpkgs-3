From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.0 -> 3.2.1, enable tests, now uses libidn2
Date: Mon, 29 Oct 2018 13:13:31 +0000
Message-ID: <49390.c433904633@nixpkgs.nixlore.dev>
In-Reply-To: <49390@nixpkgs.nixlore.dev>
References: <49390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49390#issuecomment-433904633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49390&attempt_id=44ad6e9e-e38d-43d0-a1aa-7dc1ce73eb7e)

Attempted: gmime3

Partial log (click to expand)
```
Patching '/nix/store/fnac1zqs0pgvc9jp6z2rhwjm2rz15fg4-gmime-3.2.1-dev/lib/pkgconfig/gmime-3.0.pc' includedir to output /nix/store/fnac1zqs0pgvc9jp6z2rhwjm2rz15fg4-gmime-3.2.1-dev
Moving /nix/store/rc8bb3llz78sspjv1pw8lk4ac89klbps-gmime-3.2.1/share/gir-1.0 to /nix/store/fnac1zqs0pgvc9jp6z2rhwjm2rz15fg4-gmime-3.2.1-dev/share/gir-1.0
Removing empty /nix/store/rc8bb3llz78sspjv1pw8lk4ac89klbps-gmime-3.2.1/share/ and (possibly) its parents
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rc8bb3llz78sspjv1pw8lk4ac89klbps-gmime-3.2.1/lib
/nix/store/rc8bb3llz78sspjv1pw8lk4ac89klbps-gmime-3.2.1
patching script interpreter paths in /nix/store/rc8bb3llz78sspjv1pw8lk4ac89klbps-gmime-3.2.1
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnac1zqs0pgvc9jp6z2rhwjm2rz15fg4-gmime-3.2.1-dev/lib
patching script interpreter paths in /nix/store/fnac1zqs0pgvc9jp6z2rhwjm2rz15fg4-gmime-3.2.1-dev
```
