From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 18:31:24 +0000
Message-ID: <36042.c369336480@nixpkgs.nixlore.dev>
In-Reply-To: <36042@nixpkgs.nixlore.dev>
References: <36042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36042#issuecomment-369336480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36042&attempt_id=b4a451c7-5bac-4713-882f-d33ec5b4c931)

Partial log (click to expand)
```
shrinking /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6/lib/libsynthv1_ui.so.0.8.6
shrinking /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6/lib/libsynthv1.so.0.8.6
gzipping man pages under /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6/lib  /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6/bin
patching script interpreter paths in /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6
checking for references to /build in /nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/06nxlh0289h9p57wvnih1n8cfdwp62r7-synthv1-0.8.6
```
