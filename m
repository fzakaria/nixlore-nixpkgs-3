From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.Apache-AuthCookie: init at 3.27
Date: Sat, 04 Aug 2018 11:19:32 +0000
Message-ID: <44437.c410442595@nixpkgs.nixlore.dev>
In-Reply-To: <44437@nixpkgs.nixlore.dev>
References: <44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44437#issuecomment-410442595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44437&attempt_id=ef1da703-e5aa-4434-bd55-a108c983abc7)

Attempted: perlPackages.ApacheAuthCookie

Partial log (click to expand)
```
running tests
check flags: SHELL=/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash VERBOSE=y test
"/nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl" -Iblib/arch -Iblib/lib \
t/TEST  -clean
[warning] setting ulimit to allow core files
ulimit -c unlimited; /nix/store/9wd0qq24kqkn0jrz1kzh293k5p869im9-perl-5.24.4/bin/perl /build/Apache-AuthCookie-3.27/t/TEST -clean
Use of uninitialized value $proto in socket at /nix/store/vxl9imbfrsa2v2wyb6ghcjzggad9qzpz-perl-Apache-Test-1.40/lib/perl5/site_perl/5.24.4/x86_64-linux-thread-multi/Apache/TestServer.pm line 383.
make: *** [Makefile:910: test_clean] Error 2
builder for '/nix/store/jah61dzcz4rwdbbxs17nh60b3hkznsgc-perl-Apache-AuthCookie-3.27.drv' failed with exit code 2
error: build of '/nix/store/jah61dzcz4rwdbbxs17nh60b3hkznsgc-perl-Apache-AuthCookie-3.27.drv' failed
```
