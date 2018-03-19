From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit: wrap python scripts
Date: Mon, 19 Mar 2018 22:35:12 +0000
Message-ID: <37384.c374407230@nixpkgs.nixlore.dev>
In-Reply-To: <37384@nixpkgs.nixlore.dev>
References: <37384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37384#issuecomment-374407230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37384&attempt_id=1e8c7dd2-097e-498b-82c8-f80c4e97b642)

Attempted: cgit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib
patching script interpreter paths in /nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/html-converters/txt2html: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/html-converters/man2html: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/html-converters/rst2html: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/commit-links.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/about-formatting.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1/lib/cgit/filters/syntax-highlighting.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-cgit-1.1.drv-0 in /nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1...
/nix/store/z79hdpx5nj2d3fqcpxh57wmz77gbnyv7-cgit-1.1
```
