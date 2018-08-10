From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: thespian: 3.9.2 -> 3.9.4
Date: Fri, 10 Aug 2018 06:30:49 +0000
Message-ID: <44857.c411988761@nixpkgs.nixlore.dev>
In-Reply-To: <44857@nixpkgs.nixlore.dev>
References: <44857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44857#issuecomment-411988761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44857&attempt_id=1e7c13d5-2cd7-4e14-bde5-b95578de544f)

Attempted: pythonPackages.thespian, python3Packages.thespian

Partial log (click to expand)
```
post-installation fixup
Successfully installed thespian-3.9.4
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2azzjdfrs7bg9calv4f1xv9i3ily8a7l-python2.7-thespian-3.9.4/lib
/private/tmp/nix-build-python3.6-thespian-3.9.4.drv-0/thespian-3.9.4
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v5jkwv6h6mahyrw0qm8wyzhdyks28fq-python3.6-thespian-3.9.4/lib
patching script interpreter paths in /nix/store/2azzjdfrs7bg9calv4f1xv9i3ily8a7l-python2.7-thespian-3.9.4
patching script interpreter paths in /nix/store/4v5jkwv6h6mahyrw0qm8wyzhdyks28fq-python3.6-thespian-3.9.4
```
