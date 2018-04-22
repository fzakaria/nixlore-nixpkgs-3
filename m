From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Sun, 22 Apr 2018 16:04:35 +0000
Message-ID: <36572.c383392118@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-383392118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=76e6b49d-2f09-42a6-a33d-e2f048e4a02e)

Attempted: gperftools

Partial log (click to expand)
```
  void** out = new void*[out_len];
               ^
src/stack_trace_table.cc:117:16: note: if you supply your own aligned allocation functions, use -Wno-aligned-allocation-unavailable to silence this diagnostic
1 warning and 2 errors generated.
make: *** [Makefile:5724: src/tcm_min_asserts_unittest-stack_trace_table.o] Error 1
make: *** Waiting for unfinished jobs....
1 warning generated.
1 warning generated.
builder for '/nix/store/zy6vb4335hjj2gz344mm28dzwd9nr1ks-gperftools-2.6.3.drv' failed with exit code 2
error: build of '/nix/store/zy6vb4335hjj2gz344mm28dzwd9nr1ks-gperftools-2.6.3.drv' failed
```
