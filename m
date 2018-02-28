From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tintin: 2.01.1 -> 2.01.4
Date: Wed, 28 Feb 2018 05:01:59 +0000
Message-ID: <36059.c369122404@nixpkgs.nixlore.dev>
In-Reply-To: <36059@nixpkgs.nixlore.dev>
References: <36059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36059#issuecomment-369122404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36059&attempt_id=b3f5da99-3c59-4965-87b4-a3fe6869513c)

Partial log (click to expand)
```
mkdir -p /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4/bin
cp tt++ /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4
shrinking /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4/bin/tt++
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4/bin 
patching script interpreter paths in /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4
checking for references to /tmp/nix-build-tintin-2.01.4.drv-0 in /nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4...
/nix/store/pbqmal61ij37i421gy0fjrjv7awg3r7p-tintin-2.01.4
```
