From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 03:18:18 +0000
Message-ID: <45744.c426872258@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-426872258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45744&attempt_id=3d8e491e-0470-436c-93c8-0cf504813b80)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0/bin/xargs
shrinking /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0/libexec  /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0/bin
checking for references to /build in /nix/store/125sn8gi3d921cpbg0qbg98m8iz0rfjf-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g3p3glf98bvc32pki5ng33a1ikr7jkkw-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/g3p3glf98bvc32pki5ng33a1ikr7jkkw-findutils-4.6.0-info...
building '/nix/store/8py47597jwnjlxc360b3d8v0maqgj9a8-stdenv-linux.drv'...
```
