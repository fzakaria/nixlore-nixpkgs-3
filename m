From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Tue, 03 Apr 2018 19:37:18 +0000
Message-ID: <38403.c378370503@nixpkgs.nixlore.dev>
In-Reply-To: <38403@nixpkgs.nixlore.dev>
References: <38403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38403#issuecomment-378370503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38403&attempt_id=994f9da7-38bb-4714-89ab-d77c134ec98e)

Attempted: mpg123

Partial log (click to expand)
```
shrinking /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/lib/mpg123/output_alsa.so
shrinking /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/lib/mpg123/output_dummy.so
shrinking /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/lib/libout123.so.0.2.2
shrinking /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/lib/libmpg123.so.0.44.8
gzipping man pages under /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/lib  /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10
checking for references to /build in /nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10...
/nix/store/52ljq9q7pnapnpxnik363nq2glgp26kl-mpg123-1.25.10
```
