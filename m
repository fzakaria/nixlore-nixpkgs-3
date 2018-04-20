From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_3: 0.3.30 -> 0.3.34
Date: Fri, 20 Apr 2018 13:11:45 +0000
Message-ID: <39241.c383091157@nixpkgs.nixlore.dev>
In-Reply-To: <39241@nixpkgs.nixlore.dev>
References: <39241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39241#issuecomment-383091157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39241&attempt_id=f8fe357c-31ea-450c-9202-5e0e8a064c8c)

Attempted: gegl_0_3

Partial log (click to expand)
```
shrinking /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib/gegl-0.3/gegl-common.so
shrinking /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib/gegl-0.3/gegl-core.so
shrinking /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib/libgegl-sc-0.3.so
shrinking /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib/libgegl-npd-0.3.so
shrinking /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib/libgegl-0.3.so.0.334.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/lib  /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34/bin
patching script interpreter paths in /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34
checking for references to /build in /nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34...
/nix/store/i74yg5qh9x6gx2cc7b25s1vzjj22zmfv-gegl-0.3.34
```
