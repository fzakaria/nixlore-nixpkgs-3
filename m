From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.42.1 -> 0.46
Date: Thu, 02 Aug 2018 18:47:29 +0000
Message-ID: <44363.c410029578@nixpkgs.nixlore.dev>
In-Reply-To: <44363@nixpkgs.nixlore.dev>
References: <44363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44363#issuecomment-410029578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44363&attempt_id=e14f99d2-336f-4bd4-9657-013ba4dbb68b)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin
shrinking /nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin/bin/hugo
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin/bin
patching script interpreter paths in /nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin
checking for references to /build in /nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/zzbv7xdby3aswsp1ak8qfxa4za46i5py-hugo-0.46-bin
```
