From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwpg: 0.3.0 -> 0.3.2
Date: Tue, 27 Feb 2018 06:16:07 +0000
Message-ID: <35816.c368759659@nixpkgs.nixlore.dev>
In-Reply-To: <35816@nixpkgs.nixlore.dev>
References: <35816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35816#issuecomment-368759659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35816&attempt_id=4d029025-1852-4597-a7f9-4d54a2901490)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libwpg-0.3.2.drv-0/libwpg-0.3.2'
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/g22cfxlp3dlk3aq7z645ics33i2nn36q-libwpg-0.3.2/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libwpg-0.3.pc '/nix/store/g22cfxlp3dlk3aq7z645ics33i2nn36q-libwpg-0.3.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libwpg-0.3.2.drv-0/libwpg-0.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-libwpg-0.3.2.drv-0/libwpg-0.3.2'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g22cfxlp3dlk3aq7z645ics33i2nn36q-libwpg-0.3.2/lib  /nix/store/g22cfxlp3dlk3aq7z645ics33i2nn36q-libwpg-0.3.2/bin
patching script interpreter paths in /nix/store/g22cfxlp3dlk3aq7z645ics33i2nn36q-libwpg-0.3.2
```
