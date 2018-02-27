From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdap: 3.18.3 -> 3.19.1
Date: Tue, 27 Feb 2018 05:41:46 +0000
Message-ID: <35768.c368754251@nixpkgs.nixlore.dev>
In-Reply-To: <35768@nixpkgs.nixlore.dev>
References: <35768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35768#issuecomment-368754251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35768&attempt_id=e4dffe8e-a298-4f04-b84b-853a25288ab5)

Partial log (click to expand)
```
shrinking /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/lib/libdapclient.so.6.1.7
shrinking /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/lib/libdap.so.25.0.1
gzipping man pages under /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/lib  /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/bin
patching script interpreter paths in /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1
/nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/bin/dap-config-pkgconfig: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1/bin/dap-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1...
/nix/store/i0a6a6ycx4wlvglk91kipf5h63h5jzga-libdap-3.19.1
```
