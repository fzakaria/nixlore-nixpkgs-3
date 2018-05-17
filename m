From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.46 -> 0.1.48
Date: Thu, 17 May 2018 20:01:07 +0000
Message-ID: <40699.c389991056@nixpkgs.nixlore.dev>
In-Reply-To: <40699@nixpkgs.nixlore.dev>
References: <40699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40699#issuecomment-389991056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40699&attempt_id=04c3b4ea-767a-4312-99dd-8cd98bd07eb1)

Attempted: babl

Partial log (click to expand)
```
shrinking /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib/babl-0.1/CIE.so
shrinking /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib/babl-0.1/cairo.so
shrinking /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib/babl-0.1/u32.so
shrinking /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib/babl-0.1/u16.so
shrinking /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib/libbabl-0.1.so.0.147.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48/lib
patching script interpreter paths in /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48
checking for references to /build in /nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48...
/nix/store/3hlwxs575n2l19dqyfxjl3bv0ckrl1w4-babl-0.1.48
```
