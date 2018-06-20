From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 22:07:05 +0000
Message-ID: <42310.c398913103@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398913103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=99e0a0a3-9aa5-4e65-a61f-f1b6d695dad0)

Attempted: lxqt.pavucontrol-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0
shrinking /nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0/bin/pavucontrol-qt
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0/bin
patching script interpreter paths in /nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0
checking for references to /build in /nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/hbn1lbvdl2gzk3jd4k1zwdn78i8gmz33-pavucontrol-qt-0.4.0
```
