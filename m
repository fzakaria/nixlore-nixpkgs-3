From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: Fix path to mount and findmnt command
Date: Thu, 31 May 2018 07:24:27 +0000
Message-ID: <41272.c393435158@nixpkgs.nixlore.dev>
In-Reply-To: <41272@nixpkgs.nixlore.dev>
References: <41272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41272#issuecomment-393435158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41272&attempt_id=6f995be5-0652-4148-b586-08cf6f229ee8)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0
shrinking /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0
checking for references to /build in /nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0...
/nix/store/y1q8bsdfa4p3vwzvgbbh3my3wipxbj9g-openshift-origin-3.9.0
```
