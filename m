From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: 2.1.1 -> 2.2.0
Date: Fri, 30 Mar 2018 02:26:12 +0000
Message-ID: <38089.c377427756@nixpkgs.nixlore.dev>
In-Reply-To: <38089@nixpkgs.nixlore.dev>
References: <38089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38089#issuecomment-377427756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38089&attempt_id=f5224272-d4a3-4b60-b7fd-d77f6e343de5)

Attempted: knot-resolver

Partial log (click to expand)
```
Patching '/nix/store/0xvsdb0ls7mjjigk69rsilgn25c79p2a-knot-resolver-2.2.0-dev/lib/pkgconfig/libkres.pc' includedir to output /nix/store/0xvsdb0ls7mjjigk69rsilgn25c79p2a-knot-resolver-2.2.0-dev
gzipping man pages under /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0/lib  /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0/sbin
patching script interpreter paths in /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0
moving /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0/sbin/* to /nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0/bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0xvsdb0ls7mjjigk69rsilgn25c79p2a-knot-resolver-2.2.0-dev/lib
patching script interpreter paths in /nix/store/0xvsdb0ls7mjjigk69rsilgn25c79p2a-knot-resolver-2.2.0-dev
/nix/store/8kc3mcyrhfjkp1vi272l2ybvv4qc5w0x-knot-resolver-2.2.0
```
