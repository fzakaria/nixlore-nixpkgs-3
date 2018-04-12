From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [18.03]: Cherry-pick various fixes from master
Date: Thu, 12 Apr 2018 06:51:30 +0000
Message-ID: <38823.c380697530@nixpkgs.nixlore.dev>
In-Reply-To: <38823@nixpkgs.nixlore.dev>
References: <38823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38823#issuecomment-380697530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38823&attempt_id=607dffd2-fa1f-4015-b514-ae10ecdbd39a)

Attempted: commandergenius, openshift

The following builds were skipped because they don't evaluate on aarch64-linux: hpx, opendylan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0
shrinking /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0
checking for references to /build in /nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0...
/nix/store/wqirshh5n3d1r8fj46yl55zhwc0mq7pb-commandergenius-2.2.0
/nix/store/bh27in7v7nhishry5bqhnfbgf0vbdc3r-openshift-origin-3.9.0
```
