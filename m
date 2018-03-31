From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json_c: 0.13 -> 0.13.1
Date: Sat, 31 Mar 2018 14:05:40 +0000
Message-ID: <38222.c377695405@nixpkgs.nixlore.dev>
In-Reply-To: <38222@nixpkgs.nixlore.dev>
References: <38222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38222#issuecomment-377695405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38222&attempt_id=5c6853d8-1fe1-4d08-abbd-fa7fadaf1e37)

Attempted: json_c

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6v3jv12lashia7p2q80hfkx646kx3mhh-json-c-0.13.1/lib
patching script interpreter paths in /nix/store/6v3jv12lashia7p2q80hfkx646kx3mhh-json-c-0.13.1
checking for references to /build in /nix/store/6v3jv12lashia7p2q80hfkx646kx3mhh-json-c-0.13.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/d7hd7rziikxwh66vgnxkzixnk7p8pgqj-json-c-0.13.1-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7hd7rziikxwh66vgnxkzixnk7p8pgqj-json-c-0.13.1-dev/lib
patching script interpreter paths in /nix/store/d7hd7rziikxwh66vgnxkzixnk7p8pgqj-json-c-0.13.1-dev
checking for references to /build in /nix/store/d7hd7rziikxwh66vgnxkzixnk7p8pgqj-json-c-0.13.1-dev...
/nix/store/6v3jv12lashia7p2q80hfkx646kx3mhh-json-c-0.13.1
```
