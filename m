From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.0.5 -> 3.2.0
Date: Mon, 23 Apr 2018 08:11:38 +0000
Message-ID: <39357.c383491123@nixpkgs.nixlore.dev>
In-Reply-To: <39357@nixpkgs.nixlore.dev>
References: <39357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39357#issuecomment-383491123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39357&attempt_id=decd9c14-d3ba-48b8-a8c2-fb3a0de36597)

Attempted: gmime3

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/csbr0dlyqbnc67hicmdsss693169d762-gmime-3.2.0/share': Directory not empty
Patching '/nix/store/33kcw6yazwsg1w02fr2wnswqnxhds8s0-gmime-3.2.0-dev/lib/pkgconfig/gmime-3.0.pc' includedir to output /nix/store/33kcw6yazwsg1w02fr2wnswqnxhds8s0-gmime-3.2.0-dev
Moving /nix/store/csbr0dlyqbnc67hicmdsss693169d762-gmime-3.2.0/share/gir-1.0 to /nix/store/33kcw6yazwsg1w02fr2wnswqnxhds8s0-gmime-3.2.0-dev/share/gir-1.0
Removing empty /nix/store/csbr0dlyqbnc67hicmdsss693169d762-gmime-3.2.0/share/ and (possibly) its parents
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/csbr0dlyqbnc67hicmdsss693169d762-gmime-3.2.0/lib
patching script interpreter paths in /nix/store/csbr0dlyqbnc67hicmdsss693169d762-gmime-3.2.0
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/33kcw6yazwsg1w02fr2wnswqnxhds8s0-gmime-3.2.0-dev/lib
patching script interpreter paths in /nix/store/33kcw6yazwsg1w02fr2wnswqnxhds8s0-gmime-3.2.0-dev
```
