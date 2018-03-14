From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-desktop-schemas: 3.24.1 -> 3.28.0
Date: Wed, 14 Mar 2018 18:09:32 +0000
Message-ID: <36999.c373121559@nixpkgs.nixlore.dev>
In-Reply-To: <36999@nixpkgs.nixlore.dev>
References: <36999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36999#issuecomment-373121559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36999&attempt_id=69f8c495-fe2d-43ac-966d-3388d54ecdfd)

Attempted: gsettings-desktop-schemas

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 gsettings-desktop-schemas.pc '/nix/store/0kjz6jajs15pap3pk5wy72axyfz4xq6k-gsettings-desktop-schemas-3.28.0/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-gsettings-desktop-schemas-3.28.0.drv-0/gsettings-desktop-schemas-3.28.0'
make[1]: Leaving directory '/private/tmp/nix-build-gsettings-desktop-schemas-3.28.0.drv-0/gsettings-desktop-schemas-3.28.0'
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kjz6jajs15pap3pk5wy72axyfz4xq6k-gsettings-desktop-schemas-3.28.0/lib
patching script interpreter paths in /nix/store/0kjz6jajs15pap3pk5wy72axyfz4xq6k-gsettings-desktop-schemas-3.28.0
/nix/store/0kjz6jajs15pap3pk5wy72axyfz4xq6k-gsettings-desktop-schemas-3.28.0
```
