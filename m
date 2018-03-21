From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich2: 3.2.1 -> 3.3b1
Date: Wed, 21 Mar 2018 02:42:56 +0000
Message-ID: <37516.c374819844@nixpkgs.nixlore.dev>
In-Reply-To: <37516@nixpkgs.nixlore.dev>
References: <37516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37516#issuecomment-374819844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37516&attempt_id=155e11ae-bc3b-4093-aec6-84143f0e3dfe)

Attempted: mpich2

Partial log (click to expand)
```
shrinking /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/bin/hydra_persist
shrinking /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/lib/libmpicxx.so.0.0.0
shrinking /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/lib/libmpifort.so.0.0.0
shrinking /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/lib/libmpi.so.0.0.0
gzipping man pages under /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/lib  /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1/bin
patching script interpreter paths in /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1
checking for references to /build in /nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1...
/nix/store/g2w75va9ily4djvbhzk4swkladqpay71-mpich-3.3b1
```
