From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proboscis: move to own file and fix homepage
Date: Sat, 10 Mar 2018 09:59:02 +0000
Message-ID: <36736.c372018117@nixpkgs.nixlore.dev>
In-Reply-To: <36736@nixpkgs.nixlore.dev>
References: <36736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36736#issuecomment-372018117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36736&attempt_id=194ee3a8-92c9-4d83-92a7-cddd54865623)

Partial log (click to expand)
```
Successfully installed proboscis-1.2.6.0
/build/proboscis-1.2.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r6wa8qh3nq6z0sg5y1jbzsvgq87v9crx-python3.6-proboscis-1.2.6.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6wa8qh3nq6z0sg5y1jbzsvgq87v9crx-python3.6-proboscis-1.2.6.0/lib
patching script interpreter paths in /nix/store/r6wa8qh3nq6z0sg5y1jbzsvgq87v9crx-python3.6-proboscis-1.2.6.0
checking for references to /build in /nix/store/r6wa8qh3nq6z0sg5y1jbzsvgq87v9crx-python3.6-proboscis-1.2.6.0...
/nix/store/l8gqbq1bvidd6l1qi15sg273ci952l8a-python2.7-proboscis-1.2.6.0
/nix/store/r6wa8qh3nq6z0sg5y1jbzsvgq87v9crx-python3.6-proboscis-1.2.6.0
```
