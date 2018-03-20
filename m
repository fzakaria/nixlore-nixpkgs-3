From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.1 -> 4.2.2
Date: Tue, 20 Mar 2018 15:33:53 +0000
Message-ID: <37452.c374642518@nixpkgs.nixlore.dev>
In-Reply-To: <37452@nixpkgs.nixlore.dev>
References: <37452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37452#issuecomment-374642518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37452&attempt_id=3fd0860c-517c-4244-b1aa-51b3baea037e)

Attempted: octave

Partial log (click to expand)
```
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-ls-utils.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-lsode.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-lu.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-mappers.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-matrix_type.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-max.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-mex.lo
  CXX      libinterp/corefcn/libinterp_corefcn_libcorefcn_la-mgorth.lo
building of '/nix/store/j6kzqyhskzj6ikphi9b950692gy2pr14-octave-4.2.2.drv' timed out after 3600 seconds
error: build of '/nix/store/j6kzqyhskzj6ikphi9b950692gy2pr14-octave-4.2.2.drv' failed
```
