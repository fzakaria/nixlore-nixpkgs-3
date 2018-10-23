From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.1.0.0 -> 4.1.1.0
Date: Tue, 23 Oct 2018 18:25:20 +0000
Message-ID: <48906.c432364452@nixpkgs.nixlore.dev>
In-Reply-To: <48906@nixpkgs.nixlore.dev>
References: <48906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48906#issuecomment-432364452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48906&attempt_id=9dae3f48-5206-4022-b7da-ba7c2d635e06)

Attempted: rocksndiamonds

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rocksndiamonds-4.1.1.0/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0
shrinking /nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0/bin/rocksndiamonds
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0/bin
patching script interpreter paths in /nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0
checking for references to /build in /nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0...
/nix/store/fvvbaycqhq8288gbh5va2800ddx7mqda-rocksndiamonds-4.1.1.0
```
