From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 26 -> 27
Date: Fri, 09 Mar 2018 11:32:49 +0000
Message-ID: <36627.c371788652@nixpkgs.nixlore.dev>
In-Reply-To: <36627@nixpkgs.nixlore.dev>
References: <36627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36627#issuecomment-371788652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36627&attempt_id=2ce78a2b-f66d-4d8c-b451-623e149c58b8)

Partial log (click to expand)
```
shrinking /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/lib/ngspice/xtradev.cm
shrinking /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/lib/ngspice/analog.cm
shrinking /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/lib/ngspice/digital.cm
shrinking /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/lib/ngspice/spice2poly.cm
shrinking /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/bin/cmpp
gzipping man pages under /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/lib  /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27/bin
patching script interpreter paths in /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27
checking for references to /build in /nix/store/1ma6dn7l4hsjdxsb2f6drilwinb5yymr-ngspice-27...
```
