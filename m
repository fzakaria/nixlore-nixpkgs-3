From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable synctexSupport by default
Date: Thu, 20 Sep 2018 18:56:34 +0000
Message-ID: <47033.c423294967@nixpkgs.nixlore.dev>
In-Reply-To: <47033@nixpkgs.nixlore.dev>
References: <47033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47033#issuecomment-423294967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47033&attempt_id=641703e9-aaa9-48bf-ab90-12d36e17a9f0)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r29vx4kbpp0xn49y4bf10b2b5kbmrc27-zathura-ps-0.2.6
shrinking /nix/store/r29vx4kbpp0xn49y4bf10b2b5kbmrc27-zathura-ps-0.2.6/lib/zathura/libps.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r29vx4kbpp0xn49y4bf10b2b5kbmrc27-zathura-ps-0.2.6/lib
patching script interpreter paths in /nix/store/r29vx4kbpp0xn49y4bf10b2b5kbmrc27-zathura-ps-0.2.6
checking for references to /build in /nix/store/r29vx4kbpp0xn49y4bf10b2b5kbmrc27-zathura-ps-0.2.6...
building '/nix/store/6vjgxq0pchpps3b8cxzz160r69gh77gb-zathura-with-plugins-0.4.0.drv'...
/nix/store/x5v0wjnld3wjf9s262f719y1dlk5bcl8-zathura-with-plugins-0.4.0
```
