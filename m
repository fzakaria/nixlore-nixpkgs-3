From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partio: 1.1.0 -> 2018-03-01
Date: Fri, 02 Mar 2018 14:29:25 +0000
Message-ID: <36158.c369935446@nixpkgs.nixlore.dev>
In-Reply-To: <36158@nixpkgs.nixlore.dev>
References: <36158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36158#issuecomment-369935446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36158&attempt_id=3e25d3c0-dae8-4b10-b397-777a66895921)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zkrcqibks48y1r6zh5jm9fcnd9915b8n-partio-2018-03-01
checking for references to /build in /nix/store/zkrcqibks48y1r6zh5jm9fcnd9915b8n-partio-2018-03-01...
shrinking RPATHs of ELF executables and libraries in /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib
shrinking /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib/lib/python2.7/site-packages/_partio.so
shrinking /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib/lib/libpartio.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib/lib
patching script interpreter paths in /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib
checking for references to /build in /nix/store/gfjrh49mr3nc60z5nvfq71q84r5sfrbi-partio-2018-03-01-lib...
/nix/store/s237f06hszjw8rp4rsh702fvxn2xv1kh-partio-2018-03-01-dev
```
