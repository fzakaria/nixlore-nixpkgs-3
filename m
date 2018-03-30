From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confuse: 2.7 -> 3.2.1
Date: Fri, 30 Mar 2018 05:00:42 +0000
Message-ID: <38103.c377445586@nixpkgs.nixlore.dev>
In-Reply-To: <38103@nixpkgs.nixlore.dev>
References: <38103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38103#issuecomment-377445586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38103&attempt_id=20a827aa-9b3b-4d8e-8bfc-aea14449ba86)

Attempted: confuse

Partial log (click to expand)
```
make[2]: Leaving directory '/build/confuse-3.2.1'
make[1]: Leaving directory '/build/confuse-3.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1
shrinking /nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1/lib/libconfuse.so.2.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1/lib
patching script interpreter paths in /nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1
checking for references to /build in /nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1...
/nix/store/ksbs5bih8yxiyc2hkgw2vix3kfpmmb6y-confuse-3.2.1
```
