From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2018_U4 -> 2018_U5
Date: Sat, 23 Jun 2018 18:21:02 +0000
Message-ID: <42447.c399698695@nixpkgs.nixlore.dev>
In-Reply-To: <42447@nixpkgs.nixlore.dev>
References: <42447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42447#issuecomment-399698695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42447&attempt_id=eabe671d-782c-4fb1-a7b3-683371af02ec)

Attempted: tbb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5
shrinking /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5/lib/libtbb.so.2
shrinking /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5/lib/libtbbmalloc.so.2
shrinking /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5/lib/libtbbmalloc_proxy.so.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5/lib
patching script interpreter paths in /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5
checking for references to /build in /nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5...
/nix/store/xhqkrh6rrs3ji21v1rdicm3f50j1ildx-tbb-2018_U5
```
