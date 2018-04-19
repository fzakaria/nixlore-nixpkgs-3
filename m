From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Thu, 19 Apr 2018 13:44:29 +0000
Message-ID: <39121.c382741127@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-382741127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39121&attempt_id=ae02a904-8d40-4fa4-bfb9-7db731230d10)

Attempted: passExtensions.import, passExtensions.otp, passExtensions.tomb, passExtensions.update

Partial log (click to expand)
```
gzipping man pages under /nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0/lib
patching script interpreter paths in /nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0
/nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0/lib/password-store/extensions/update.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0...
/nix/store/f3jq07ypd133awrr43gc7kj4y5q0a0dz-pass-import-2.2
/nix/store/pbxyy18sab62q5wcalgg7r1rahns16is-pass-otp-1.1.0
/nix/store/pw26y9x3pwkgsvqc7kvwmv6hbjj6j1lp-pass-tomb-1.1
/nix/store/xfr9vcna20232l230dk9q7bzch5zr6s1-pass-update-2.0
```
