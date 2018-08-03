From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Fri, 03 Aug 2018 00:15:16 +0000
Message-ID: <43127.c410105789@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410105789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=85323b44-08a3-4af6-88bb-10c4f2dbc058)

Attempted: polkit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115
shrinking /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115/lib/libpolkit-agent-1.so.0.0.0
shrinking /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115/lib/polkit-1/polkit-agent-helper-1
shrinking /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115/lib/polkit-1/polkitd
shrinking /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115/lib/libpolkit-gobject-1.so.0.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115/lib
patching script interpreter paths in /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115
checking for references to /build in /nix/store/bvgwmw0vmz6n7fgbycs96qmxikjbnvi4-polkit-0.115...
/nix/store/9k139ppamj0c70p28jimy7c9cfig2hsv-polkit-0.115-bin
```
