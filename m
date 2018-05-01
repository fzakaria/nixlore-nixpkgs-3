From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Tue, 01 May 2018 07:33:01 +0000
Message-ID: <39795.c385616772@nixpkgs.nixlore.dev>
In-Reply-To: <39795@nixpkgs.nixlore.dev>
References: <39795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39795#issuecomment-385616772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39795&attempt_id=221a93a1-ac2f-4df5-a5d2-744a05070a43)

Attempted: atlas

Partial log (click to expand)
```
   900000:dr2_sse.c (M=910, N=18, lda=917) gets 9804.13 MFLOPS
   900000:dr2_sse.c (M=1024, N=16, lda=1029) gets 10169.11 MFLOPS
   900000:dr2_sse.c (M=819, N=20, lda=826) gets 11036.48 MFLOPS
   mu=8, nu=1, mflop[3]=9406.97
   mu=8, nu=2, mflop[3]=10459.66
   mu=8, nu=3, mflop[3]=10408.18
   mu=8, nu=4, mflop[3]=10560.23
   mu=8, nu=5, mflop[3]=10872.57
building of '/nix/store/p926v1d76bqkm813zyv6kf0bzhj0c7wd-atlas-3.10.3.drv' timed out after 4000 seconds
error: build of '/nix/store/p926v1d76bqkm813zyv6kf0bzhj0c7wd-atlas-3.10.3.drv' failed
```
