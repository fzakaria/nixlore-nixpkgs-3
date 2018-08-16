From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.2 -> 3.2.1
Date: Thu, 16 Aug 2018 20:40:36 +0000
Message-ID: <45150.c413677729@nixpkgs.nixlore.dev>
In-Reply-To: <45150@nixpkgs.nixlore.dev>
References: <45150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45150#issuecomment-413677729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45150&attempt_id=f9fe18c1-fe0d-40a7-af73-68b54db46031)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1
shrinking /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1/bin/shairport-sync
gzipping man pages under /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1/bin
patching script interpreter paths in /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1
checking for references to /build in /nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1...
/nix/store/k25r57b0jb90fb5j9c1ppi461bacrp3s-shairport-sync-3.2.1
```
