From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumping mono to 5.4.1.6 for Emby package
Date: Thu, 23 Aug 2018 22:34:25 +0000
Message-ID: <45516.c415592485@nixpkgs.nixlore.dev>
In-Reply-To: <45516@nixpkgs.nixlore.dev>
References: <45516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45516#issuecomment-415592485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45516&attempt_id=07cf095e-660f-4180-9ad5-eee82a3868c9)

Attempted: emby

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n901pdq6wd33y9crml9s0g72pw3bvzsg-emby-3.4.1.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/n901pdq6wd33y9crml9s0g72pw3bvzsg-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/n901pdq6wd33y9crml9s0g72pw3bvzsg-emby-3.4.1.0
checking for references to /build in /nix/store/n901pdq6wd33y9crml9s0g72pw3bvzsg-emby-3.4.1.0...
/nix/store/n901pdq6wd33y9crml9s0g72pw3bvzsg-emby-3.4.1.0
```
