From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Fri, 23 Feb 2018 05:13:59 +0000
Message-ID: <35109.c367912038@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-367912038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=d4648def-534f-4e0d-9698-73840145d3ee)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7
shrinking /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7/bin/arpoison
gzipping man pages under /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7/bin
patching script interpreter paths in /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7
checking for references to /build in /nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7...
/nix/store/cvlag9pc78bczw50fjlx70hyxfl5j59k-arpoison-0.7
```
