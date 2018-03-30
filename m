From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Fri, 30 Mar 2018 07:36:13 +0000
Message-ID: <36506.c377467155@nixpkgs.nixlore.dev>
In-Reply-To: <36506@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#issuecomment-377467155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36506&attempt_id=73606184-fa96-47db-9a61-0120eb7560ad)

Attempted: pythonPackages.pysdl2, python3Packages.pysdl2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nqjdy445f7fpz91750bzsh4ffi6x6mfi-python2.7-PySDL2-0.9.6
checking for references to /build in /nix/store/nqjdy445f7fpz91750bzsh4ffi6x6mfi-python2.7-PySDL2-0.9.6...
Successfully installed PySDL2-0.9.6
/build/PySDL2-0.9.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fvnlf82pf7gf41wvimnkz5km39lviyi-python3.6-PySDL2-0.9.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fvnlf82pf7gf41wvimnkz5km39lviyi-python3.6-PySDL2-0.9.6/lib
patching script interpreter paths in /nix/store/4fvnlf82pf7gf41wvimnkz5km39lviyi-python3.6-PySDL2-0.9.6
checking for references to /build in /nix/store/4fvnlf82pf7gf41wvimnkz5km39lviyi-python3.6-PySDL2-0.9.6...
```
