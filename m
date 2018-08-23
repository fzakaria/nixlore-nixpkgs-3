From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Thu, 23 Aug 2018 09:58:39 +0000
Message-ID: <45336.c415360957@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-415360957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=314e9820-4621-4310-8fde-a437518b5f49)

Attempted: Fabric, SDL_image, SDL_mixer, Xaw3d, _9pfs, aacskeys, aefs

Partial log (click to expand)
```
 /nix/store/rhzcwaz7xk6dq9z2h9yca0z7wx0nwg7c-coreutils-8.29/bin/install -c -m 644 xaw3d.pc '/nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3/lib/pkgconfig'
make[2]: Leaving directory '/build/libXaw3d-1.6.3'
make[1]: Leaving directory '/build/libXaw3d-1.6.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3
shrinking /nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3/lib/libXaw3d.so.8.0.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3
checking for references to /build in /nix/store/bjfsydqcq0b4j8bpwn5wn7nj5z601lm9-Xaw3d-1.6.3...
```
