From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdk_aac: 0.1.5 -> 0.1.6
Date: Tue, 20 Mar 2018 09:37:58 +0000
Message-ID: <37423.c374532833@nixpkgs.nixlore.dev>
In-Reply-To: <37423@nixpkgs.nixlore.dev>
References: <37423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37423#issuecomment-374532833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37423&attempt_id=0c3b6ab6-0202-4d0a-88ff-149a03ff836b)

Attempted: fdk_aac

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 fdk-aac.pc '/nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6/lib/pkgconfig'
make[1]: Leaving directory '/build/fdk-aac-0.1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6
shrinking /nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6/lib/libfdk-aac.so.1.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6/lib
patching script interpreter paths in /nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6
checking for references to /build in /nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6...
/nix/store/l9q0676w1cz74wm0h7xfhzmiairz798z-fdk-aac-0.1.6
```
