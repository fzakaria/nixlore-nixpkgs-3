From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.0.0 -> 1.1.0
Date: Mon, 07 May 2018 11:37:37 +0000
Message-ID: <40110.c387038222@nixpkgs.nixlore.dev>
In-Reply-To: <40110@nixpkgs.nixlore.dev>
References: <40110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40110#issuecomment-387038222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40110&attempt_id=ffdf2404-5e12-45f6-bfe0-6bba6f071787)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0
shrinking /nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0/bin/fwup
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0/bin
patching script interpreter paths in /nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0
/nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0...
/nix/store/37baank8iw1ksnyhg0m90y0p9sazyhv7-fwup-1.1.0
```
