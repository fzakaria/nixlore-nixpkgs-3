From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.7 -> 4.3.9
Date: Fri, 26 Oct 2018 19:22:10 +0000
Message-ID: <49179.c433516697@nixpkgs.nixlore.dev>
In-Reply-To: <49179@nixpkgs.nixlore.dev>
References: <49179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49179#issuecomment-433516697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49179&attempt_id=520e1b35-c907-4368-af43-073b4086d671)

Attempted: pulseeffects

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/aj808sl571k017xi4j7vpbng4fc96rn3-gst-plugins-bad-1.14.2/lib  /nix/store/aj808sl571k017xi4j7vpbng4fc96rn3-gst-plugins-bad-1.14.2/bin
patching script interpreter paths in /nix/store/aj808sl571k017xi4j7vpbng4fc96rn3-gst-plugins-bad-1.14.2
checking for references to /build in /nix/store/aj808sl571k017xi4j7vpbng4fc96rn3-gst-plugins-bad-1.14.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/wc2xhlrrikg20zsmav1psnvrqfa6lhpl-gst-plugins-bad-1.14.2-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc2xhlrrikg20zsmav1psnvrqfa6lhpl-gst-plugins-bad-1.14.2-dev/lib
patching script interpreter paths in /nix/store/wc2xhlrrikg20zsmav1psnvrqfa6lhpl-gst-plugins-bad-1.14.2-dev
checking for references to /build in /nix/store/wc2xhlrrikg20zsmav1psnvrqfa6lhpl-gst-plugins-bad-1.14.2-dev...
cannot build derivation '/nix/store/dfxxl96ygd1a3n03fv6hv2jp8y6zziyw-pulseeffects-4.3.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dfxxl96ygd1a3n03fv6hv2jp8y6zziyw-pulseeffects-4.3.9.drv' failed
```
