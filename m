From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacvim: init at 2018-05-16
Date: Wed, 16 May 2018 19:24:03 +0000
Message-ID: <40607.c389636483@nixpkgs.nixlore.dev>
In-Reply-To: <40607@nixpkgs.nixlore.dev>
References: <40607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40607#issuecomment-389636483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40607&attempt_id=ceb9e7ed-a5f6-4668-9d19-b3f22160c6de)

Attempted: pacvim

Partial log (click to expand)
```
install -d /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16/share/pacvim-maps
install -t /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16/share/pacvim-maps maps/map8.txt maps/map6.txt maps/map7.txt maps/map4.txt maps/map9.txt maps/map2.txt maps/map5.txt maps/map3.txt maps/map1.txt maps/map0.txt
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16
shrinking /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16/bin/pacvim
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16/bin
patching script interpreter paths in /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16
checking for references to /build in /nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16...
/nix/store/2fwamdhr3z2f5x6w1wgxxq0igbx0lj2h-pacvim-2018-05-16
```
