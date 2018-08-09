From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: fix and clean
Date: Thu, 09 Aug 2018 22:22:30 +0000
Message-ID: <44846.c411916980@nixpkgs.nixlore.dev>
In-Reply-To: <44846@nixpkgs.nixlore.dev>
References: <44846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44846#issuecomment-411916980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44846&attempt_id=a7880f9a-d387-4547-90c1-01edaf69ad18)

Attempted: goa

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin
shrinking /nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin/bin/goagen
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin/bin
patching script interpreter paths in /nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin
checking for references to /build in /nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/bpw3ldxnq0mxwgf0lq0kl1lh0b4w2i52-goa-1.0.0-bin
```
