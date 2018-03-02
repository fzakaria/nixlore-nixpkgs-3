From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.4.1 -> 6.6.0
Date: Fri, 02 Mar 2018 14:16:08 +0000
Message-ID: <36211.c369931901@nixpkgs.nixlore.dev>
In-Reply-To: <36211@nixpkgs.nixlore.dev>
References: <36211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36211#issuecomment-369931901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36211&attempt_id=dc5b3233-1362-4711-8ac2-cc596b3a8554)

Partial log (click to expand)
```
shrinking /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib/mlt/libmltmotion_est.so
shrinking /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib/mlt/libmltsox.so
shrinking /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib/mlt/libmltvmfx.so
shrinking /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib/libmlt.so.6.6.0
shrinking /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib/libmlt++.so.6.6.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/lib  /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0/bin 
patching script interpreter paths in /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0
checking for references to /tmp/nix-build-mlt-6.6.0.drv-0 in /nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0...
/nix/store/absapkx9ccci9mmnri67rj46r63mbad8-mlt-6.6.0
```
