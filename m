From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Sat, 31 Mar 2018 11:49:57 +0000
Message-ID: <38208.c377687503@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-377687503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=4294dc77-4579-471b-ae06-40cbc95eab5a)

Attempted: libtins

Partial log (click to expand)
```
         55 - dot11/reassoc_request (Child aborted)
         56 - dot11/reassoc_response (Child aborted)
         57 - dot11/rts (Child aborted)
         58 - radiotap (Child aborted)
         59 - wep_decrypt (Child aborted)
         60 - wpa2_decrypt (Child aborted)
Errors while running CTest
make: *** [Makefile:84: test] Error 8
builder for '/nix/store/cm763si1jigrw84my6lii72zmqvsx1qp-libtins-4.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/cm763si1jigrw84my6lii72zmqvsx1qp-libtins-4.0.drv' failed
```
