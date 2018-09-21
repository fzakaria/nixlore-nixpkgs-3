From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 0.6.0 -> 0.7.0
Date: Fri, 21 Sep 2018 20:31:00 +0000
Message-ID: <47150.c423661975@nixpkgs.nixlore.dev>
In-Reply-To: <47150@nixpkgs.nixlore.dev>
References: <47150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47150#issuecomment-423661975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47150&attempt_id=d169c465-7ea7-43b9-916c-9ba914e0c2d0)

Attempted: virglrenderer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virglrenderer-0.7.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0
shrinking /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0/bin/virgl_test_server
shrinking /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0/lib/libvirglrenderer.so.0.2.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0/lib  /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0/bin
patching script interpreter paths in /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0
checking for references to /build in /nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0...
/nix/store/8yv2vda91pcf9z9iq43780yl77n058ag-virglrenderer-0.7.0
```
