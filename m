From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacvim: init at 2018-05-16
Date: Wed, 16 May 2018 19:25:56 +0000
Message-ID: <40607.c389637004@nixpkgs.nixlore.dev>
In-Reply-To: <40607@nixpkgs.nixlore.dev>
References: <40607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40607#issuecomment-389637004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40607&attempt_id=1119c131-db5f-4d89-be40-2778da0e2e70)

Attempted: pacvim

Partial log (click to expand)
```
install -d /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16/share/pacvim-maps
install -t /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16/share/pacvim-maps maps/map8.txt maps/map9.txt maps/map6.txt maps/map5.txt maps/map4.txt maps/map2.txt maps/map7.txt maps/map3.txt maps/map1.txt maps/map0.txt
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16
shrinking /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16/bin/pacvim
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16/bin
patching script interpreter paths in /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16
checking for references to /build in /nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16...
/nix/store/il73zkgqn66sm38jhapf88qjil67dkjy-pacvim-2018-05-16
```
