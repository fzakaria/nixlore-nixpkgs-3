From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 4.1.2 -> 5.0.0
Date: Wed, 28 Feb 2018 03:58:52 +0000
Message-ID: <36005.c369113947@nixpkgs.nixlore.dev>
In-Reply-To: <36005@nixpkgs.nixlore.dev>
References: <36005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36005#issuecomment-369113947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36005&attempt_id=a3eed8a2-2822-49c3-8faa-0797f9983cc7)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-rtaudio-5.0.0.drv-0/source/tests'
make[1]: Leaving directory '/tmp/nix-build-rtaudio-5.0.0.drv-0/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0
shrinking /nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0/lib/librtaudio.so.6.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0/lib 
patching script interpreter paths in /nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0
checking for references to /tmp/nix-build-rtaudio-5.0.0.drv-0 in /nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0...
/nix/store/sxxwa9mma9933vxb4w3d2szxjqx5w773-rtaudio-5.0.0
```
