From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 03:20:17 +0000
Message-ID: <35308.c367554998@nixpkgs.nixlore.dev>
In-Reply-To: <35308@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#issuecomment-367554998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35308&attempt_id=3603bd78-716b-4579-8810-dda0cb629c6d)

Partial log (click to expand)
```
shrinking /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8/lib/libappstream.so.0.11.8
gzipping man pages under /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8/lib  /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8/bin
patching script interpreter paths in /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8
checking for references to /build in /nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8...
postPatchMkspecs
postPatchMkspecs
/nix/store/fjfi3cnz7asxz9x9jdcsldg6rh4s2q36-appstream-0.11.8
/nix/store/56k9ra3v02mhas1slbaxjsrizg20xpml-appstream-qt-0.11.8
```
