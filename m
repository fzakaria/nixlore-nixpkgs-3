From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: add package
Date: Tue, 10 Jul 2018 15:06:20 +0000
Message-ID: <43244.c403856616@nixpkgs.nixlore.dev>
In-Reply-To: <43244@nixpkgs.nixlore.dev>
References: <43244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43244#issuecomment-403856616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43244&attempt_id=3afad78b-ae8f-452f-b578-28be4665b2df)

Attempted: drone-cli

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1zl2libr26glaawqmp3h2fhqd0nlsh2v-drone-cli-0.8.6-bin/bin
patching script interpreter paths in /nix/store/1zl2libr26glaawqmp3h2fhqd0nlsh2v-drone-cli-0.8.6-bin
checking for references to /build in /nix/store/1zl2libr26glaawqmp3h2fhqd0nlsh2v-drone-cli-0.8.6-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/p62l98p9hjl5k0nxdxdp88xjxki7v6yx-drone-cli-0.8.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p62l98p9hjl5k0nxdxdp88xjxki7v6yx-drone-cli-0.8.6
/nix/store/p62l98p9hjl5k0nxdxdp88xjxki7v6yx-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/p62l98p9hjl5k0nxdxdp88xjxki7v6yx-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/p62l98p9hjl5k0nxdxdp88xjxki7v6yx-drone-cli-0.8.6...
/nix/store/1zl2libr26glaawqmp3h2fhqd0nlsh2v-drone-cli-0.8.6-bin
```
