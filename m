From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfuse: 3.0 -> 3.2.1
Date: Tue, 27 Feb 2018 05:25:10 +0000
Message-ID: <35759.c368751695@nixpkgs.nixlore.dev>
In-Reply-To: <35759@nixpkgs.nixlore.dev>
References: <35759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35759#issuecomment-368751695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35759&attempt_id=0939e791-ef10-4e0f-8435-836317c240d5)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 libconfuse.pc '/nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1/lib/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-libconfuse-3.2.1.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-libconfuse-3.2.1.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1
shrinking /nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1/lib/libconfuse.so.2.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1/lib 
patching script interpreter paths in /nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1
checking for references to /tmp/nix-build-libconfuse-3.2.1.drv-0 in /nix/store/vawbik92wwnh9y8la6xwy1cqhmra3m7s-libconfuse-3.2.1...
```
