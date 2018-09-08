From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: fix sandbox build
Date: Sat, 08 Sep 2018 13:07:51 +0000
Message-ID: <46363.c419640899@nixpkgs.nixlore.dev>
In-Reply-To: <46363@nixpkgs.nixlore.dev>
References: <46363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46363#issuecomment-419640899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46363&attempt_id=e3b0b38b-f283-47c7-b4f0-1253ccfab64c)

Attempted: jbake

Partial log (click to expand)
```
'lib/snappy-java-1.1.0.1.jar' -> '/nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1/lib/snappy-java-1.1.0.1.jar'
'lib/thymeleaf-3.0.9.RELEASE.jar' -> '/nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1/lib/thymeleaf-3.0.9.RELEASE.jar'
'lib/unbescape-1.1.5.RELEASE.jar' -> '/nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1/lib/unbescape-1.1.5.RELEASE.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1/lib  /nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1/bin
patching script interpreter paths in /nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1
checking for references to /build in /nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1...
/nix/store/qm0g6grllvxl4z00f3cg8rc5ksi0hvfb-jbake-2.6.1
```
