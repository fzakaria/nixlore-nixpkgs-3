From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sat, 17 Nov 2018 11:24:09 +0000
Message-ID: <50491.c439609494@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439609494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50491&attempt_id=9a2a0dc5-0789-40b3-85f5-35421a83a4fb)

Attempted: cmake_2_8, datefudge, mdf2iso, mr, vlc

Partial log (click to expand)
```
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/cvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/rvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4/bin/qvlc: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4...
postPatchMkspecs
/nix/store/izj6crmhfycchjrrj2rrnwphjwgfv1pj-cmake-2.8.12.2
/nix/store/f7d74kvys40ip24axvm3jhgc3b6hjz4r-datefudge-1.22
/nix/store/fznf5b79shh9y7srssjbxqv43apw4b94-mdf2iso-0.3.1
/nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726
/nix/store/l5dgjfx95ipfygwvnpfsnv1k71nc3alc-vlc-3.0.4
```
