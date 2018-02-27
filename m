From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodplug: 0.8.8.5 -> 0.8.9.0
Date: Tue, 27 Feb 2018 05:56:23 +0000
Message-ID: <35790.c368756548@nixpkgs.nixlore.dev>
In-Reply-To: <35790@nixpkgs.nixlore.dev>
References: <35790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35790#issuecomment-368756548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35790&attempt_id=0647539d-b491-46b5-b57f-db128841a25f)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/l22ay6cm7x05ca9qxfij8mg5aqxj0rj4-libmodplug-0.8.9.0/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libmodplug.pc '/nix/store/l22ay6cm7x05ca9qxfij8mg5aqxj0rj4-libmodplug-0.8.9.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libmodplug-0.8.9.0.drv-0/libmodplug-0.8.9.0'
make[1]: Leaving directory '/private/tmp/nix-build-libmodplug-0.8.9.0.drv-0/libmodplug-0.8.9.0'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l22ay6cm7x05ca9qxfij8mg5aqxj0rj4-libmodplug-0.8.9.0/lib
patching script interpreter paths in /nix/store/l22ay6cm7x05ca9qxfij8mg5aqxj0rj4-libmodplug-0.8.9.0
/nix/store/l22ay6cm7x05ca9qxfij8mg5aqxj0rj4-libmodplug-0.8.9.0
```
