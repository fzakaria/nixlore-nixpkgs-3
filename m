From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libngspice: 28 -> 29
Date: Thu, 29 Nov 2018 11:07:42 +0000
Message-ID: <50685.c442795202@nixpkgs.nixlore.dev>
In-Reply-To: <50685@nixpkgs.nixlore.dev>
References: <50685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50685#issuecomment-442795202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50685&attempt_id=3115b027-e420-4efe-81eb-a534ef22a6fe)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib/ngspice/digital.cm
shrinking /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib/ngspice/xtraevt.cm
shrinking /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib/ngspice/spice2poly.cm
shrinking /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib/ngspice/xtradev.cm
shrinking /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib/libngspice.so.0.0.0
gzipping man pages under /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/lib  /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29/bin
patching script interpreter paths in /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29
checking for references to /build in /nix/store/mslg5cghgw5s4g3qvx1j8jk761530q5p-libngspice-29...
```
