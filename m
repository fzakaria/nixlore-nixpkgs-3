From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.Apache-AuthCookie: init at 3.27
Date: Sat, 04 Aug 2018 11:19:13 +0000
Message-ID: <44437.c410442579@nixpkgs.nixlore.dev>
In-Reply-To: <44437@nixpkgs.nixlore.dev>
References: <44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44437#issuecomment-410442579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44437&attempt_id=92b697bd-7a57-4f52-baa2-ccd257e80bd0)

Attempted: perlPackages.ApacheAuthCookie

Partial log (click to expand)
```
running tests
check flags: SHELL=/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash VERBOSE=y test
"/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl" -Iblib/arch -Iblib/lib \
t/TEST  -clean
[warning] setting ulimit to allow core files
ulimit -c unlimited; /nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin/perl /build/Apache-AuthCookie-3.27/t/TEST -clean
Use of uninitialized value $proto in socket at /nix/store/2bayjm0h6py5ska3jg229lrqyiijfj8h-perl-Apache-Test-1.40/lib/perl5/site_perl/5.24.4/aarch64-linux-thread-multi/Apache/TestServer.pm line 383.
make: *** [Makefile:910: test_clean] Error 2
builder for '/nix/store/jhdwkmfm21hhrm5a53gdzbl4x2pqpb24-perl-Apache-AuthCookie-3.27.drv' failed with exit code 2
error: build of '/nix/store/jhdwkmfm21hhrm5a53gdzbl4x2pqpb24-perl-Apache-AuthCookie-3.27.drv' failed
```
