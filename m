From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Tue, 03 Apr 2018 15:35:09 +0000
Message-ID: <36760.c378293702@nixpkgs.nixlore.dev>
In-Reply-To: <36760@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#issuecomment-378293702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36760&attempt_id=47dda40a-fc97-4f59-9f4d-64b8b013d6e6)

Attempted: python2.pkgs.Rtree, python3.pkgs.Rtree

Partial log (click to expand)
```
Successfully installed Rtree-0.8.3
/build/Rtree-0.8.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z6fypbjx82a963ij8mlz49bika858582-python3.6-Rtree-0.8.3
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6fypbjx82a963ij8mlz49bika858582-python3.6-Rtree-0.8.3/lib
patching script interpreter paths in /nix/store/z6fypbjx82a963ij8mlz49bika858582-python3.6-Rtree-0.8.3
checking for references to /build in /nix/store/z6fypbjx82a963ij8mlz49bika858582-python3.6-Rtree-0.8.3...
/nix/store/f5m1hb5m5x4n06lxfaa0bai7xfgvnlhx-python2.7-Rtree-0.8.3
/nix/store/z6fypbjx82a963ij8mlz49bika858582-python3.6-Rtree-0.8.3
```
