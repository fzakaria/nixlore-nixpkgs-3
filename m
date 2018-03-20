From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.1 -> 4.2.2
Date: Tue, 20 Mar 2018 16:22:35 +0000
Message-ID: <37452.c374661579@nixpkgs.nixlore.dev>
In-Reply-To: <37452@nixpkgs.nixlore.dev>
References: <37452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37452#issuecomment-374661579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37452&attempt_id=5d4562f6-30f9-462d-8752-0cbb516c9798)

Attempted: octave

Partial log (click to expand)
```
  scripts/miscellaneous/ver.m ................................. PASS      3/3
  scripts/miscellaneous/version.m ............................. PASS     11/11
  scripts/miscellaneous/what.m ................................ PASS      2/2
  scripts/miscellaneous/xor.m ................................. PASS      8/8
  scripts/miscellaneous/zip.m .................................sh: zip: not found
 PASS      5/6
                                                                  XFAIL   1
  scripts/ode/ode23.m ......................................... PASS     37/37
building of '/nix/store/6nff4garqmrvv62hx4wq7kymld5j5121-octave-4.2.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/6nff4garqmrvv62hx4wq7kymld5j5121-octave-4.2.2.drv' failed
```
