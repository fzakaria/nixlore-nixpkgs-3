From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 03:17:52 +0000
Message-ID: <35308.c367554639@nixpkgs.nixlore.dev>
In-Reply-To: <35308@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#issuecomment-367554639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35308&attempt_id=fed46a3f-f38e-427e-b62e-3f4ab2d9a6b6)

Partial log (click to expand)
```
shrinking /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8/lib/libappstream.so.0.11.8
gzipping man pages under /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8/lib  /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8/bin 
patching script interpreter paths in /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8
checking for references to /tmp/nix-build-appstream-qt-0.11.8.drv-0 in /nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8...
postPatchMkspecs
postPatchMkspecs
/nix/store/myhavkgb90bbvncibw4jkvbr30zqflyc-appstream-0.11.8
/nix/store/45fq6f0w2s0yvi01mpdkj7596jygn1v3-appstream-qt-0.11.8
```
