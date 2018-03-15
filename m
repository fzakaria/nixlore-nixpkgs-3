From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.35 -> 0.9.36
Date: Thu, 15 Mar 2018 16:38:40 +0000
Message-ID: <37121.c373441729@nixpkgs.nixlore.dev>
In-Reply-To: <37121@nixpkgs.nixlore.dev>
References: <37121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37121#issuecomment-373441729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37121&attempt_id=51986c41-502d-4c43-90be-e0d03dde7b39)

Attempted: tevent

Partial log (click to expand)
```
* symlink /nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36/lib/libtevent.dylib (-> libtevent.0.9.36.dylib)
* installing bin/default/-tevent.inst.so as /nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36/lib/python2.7/site-packages/_tevent.so
* installing tevent.h as /nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36/include/tevent.h
Waf: Leaving directory `/private/tmp/nix-build-tevent-0.9.36.drv-0/tevent-0.9.36/bin'
'install' finished successfully (0.146s)
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36/lib
patching script interpreter paths in /nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36
/nix/store/p988c10c2a6bvc8apqymmdrdlx4wjciv-tevent-0.9.36
```
