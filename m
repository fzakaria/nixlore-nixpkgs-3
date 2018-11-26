From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.9 -> 1.0.10
Date: Mon, 26 Nov 2018 21:25:00 +0000
Message-ID: <51069.c441803454@nixpkgs.nixlore.dev>
In-Reply-To: <51069@nixpkgs.nixlore.dev>
References: <51069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51069#issuecomment-441803454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51069&attempt_id=0ee617de-dbfb-4a1b-a1dd-2476f1ace305)

Attempted: kustomize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin
shrinking /nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin/bin/kustomize
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin/bin
patching script interpreter paths in /nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin
checking for references to /build in /nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/3hn1xq0vzw1zsrjr4x6xxxw5r6cbzaag-kustomize-1.0.10-bin
```
