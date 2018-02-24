From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcdio: 0.93 -> 2.0.0
Date: Sat, 24 Feb 2018 16:15:45 +0000
Message-ID: <35474.c368239158@nixpkgs.nixlore.dev>
In-Reply-To: <35474@nixpkgs.nixlore.dev>
References: <35474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35474#issuecomment-368239158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35474&attempt_id=c5437761-c564-474f-9a2c-4c08c255c6d4)

Partial log (click to expand)
```
shrinking /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/lib/libcdio.so.18.0.0
shrinking /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/lib/libcdio++.so.1.0.0
shrinking /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/lib/libiso9660.so.11.0.0
shrinking /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/lib/libiso9660++.so.0.0.0
gzipping man pages under /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/lib  /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0/bin 
patching script interpreter paths in /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0
checking for references to /tmp/nix-build-libcdio-2.0.0.drv-0 in /nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0...
/nix/store/s9vr5b3rkza6k67b9s2zh32aj9yb865c-libcdio-2.0.0
```
