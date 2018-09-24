From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ISO/OVA closure size reductions
Date: Mon, 24 Sep 2018 20:25:22 +0000
Message-ID: <47296.c424112618@nixpkgs.nixlore.dev>
In-Reply-To: <47296@nixpkgs.nixlore.dev>
References: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296#issuecomment-424112618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47296&attempt_id=f7fd16ec-936f-4324-9aa5-7398bf1cbe13)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/2rq388pm63x3ssaq5mqdcz0r4qqri5bp-nfs-utils-2.3.2-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rq388pm63x3ssaq5mqdcz0r4qqri5bp-nfs-utils-2.3.2-lib/lib
patching script interpreter paths in /nix/store/2rq388pm63x3ssaq5mqdcz0r4qqri5bp-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/2rq388pm63x3ssaq5mqdcz0r4qqri5bp-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/lijbc1skld49kd43gg9jxarlly2paq23-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/lijbc1skld49kd43gg9jxarlly2paq23-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lijbc1skld49kd43gg9jxarlly2paq23-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/lijbc1skld49kd43gg9jxarlly2paq23-nfs-utils-2.3.2-man...
```
