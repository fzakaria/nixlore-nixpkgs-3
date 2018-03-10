From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.14.2 -> 0.15.1
Date: Sat, 10 Mar 2018 10:13:34 +0000
Message-ID: <36738.c372018897@nixpkgs.nixlore.dev>
In-Reply-To: <36738@nixpkgs.nixlore.dev>
References: <36738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36738#issuecomment-372018897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36738&attempt_id=dcd87822-421f-4aff-b446-6cef9432cf51)

Partial log (click to expand)
```
shrinking /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/bin/litecoin-qt
shrinking /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/bin/litecoin-cli
shrinking /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/bin/litecoin-tx
shrinking /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/lib  /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1/bin 
patching script interpreter paths in /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1
checking for references to /tmp/nix-build-litecoin-0.15.1.drv-0 in /nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1...
/nix/store/j7w4pj25c54fahk3xjipkmmss8q9scg7-litecoin-0.15.1
```
