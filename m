From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sat, 14 Apr 2018 08:38:30 +0000
Message-ID: <38794.c381313810@nixpkgs.nixlore.dev>
In-Reply-To: <38794@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#issuecomment-381313810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38794&attempt_id=53047e03-3899-4ccb-af77-5fb07fd29cb9)

Attempted: brial

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3
shrinking /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3/lib/libbrial.so.3.0.1
shrinking /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3/lib/libbrial_groebner.so.3.0.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3/lib 
patching script interpreter paths in /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3
checking for references to /build in /nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3...
/nix/store/im0yrp3msyl4bnvalfwbhlhi48zik1dm-brial-1.2.3
```
