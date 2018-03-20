From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.1 -> 4.2.2
Date: Tue, 20 Mar 2018 15:22:29 +0000
Message-ID: <37452.c374638180@nixpkgs.nixlore.dev>
In-Reply-To: <37452@nixpkgs.nixlore.dev>
References: <37452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37452#issuecomment-374638180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37452&attempt_id=7954d622-68e6-42cf-88ce-f263fb9012ef)

Attempted: octave

Partial log (click to expand)
```
at the end of its run indicating which dependencies were not found.

190 (of 892) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /build/octave-4.2.2/test/fntests.log).

make[3]: Leaving directory '/build/octave-4.2.2'
building of '/nix/store/6nff4garqmrvv62hx4wq7kymld5j5121-octave-4.2.2.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/6nff4garqmrvv62hx4wq7kymld5j5121-octave-4.2.2.drv' failed
```
