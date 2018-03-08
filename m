From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.80 -> 1.82
Date: Thu, 08 Mar 2018 15:24:27 +0000
Message-ID: <36504.c371520112@nixpkgs.nixlore.dev>
In-Reply-To: <36504@nixpkgs.nixlore.dev>
References: <36504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36504#issuecomment-371520112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36504&attempt_id=377202ba-b980-4baa-8d40-84ba13c097c0)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/klfqwbh75zch4zzdbwdyvk9qhgf28sln-cppcheck-1.82/bin 
patching script interpreter paths in /nix/store/klfqwbh75zch4zzdbwdyvk9qhgf28sln-cppcheck-1.82
checking for references to /tmp/nix-build-cppcheck-1.82.drv-0 in /nix/store/klfqwbh75zch4zzdbwdyvk9qhgf28sln-cppcheck-1.82...
shrinking RPATHs of ELF executables and libraries in /nix/store/ks2p5lg8jnx8zn241khwxph3xmv5vjwh-cppcheck-1.82-man
gzipping man pages under /nix/store/ks2p5lg8jnx8zn241khwxph3xmv5vjwh-cppcheck-1.82-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ks2p5lg8jnx8zn241khwxph3xmv5vjwh-cppcheck-1.82-man
checking for references to /tmp/nix-build-cppcheck-1.82.drv-0 in /nix/store/ks2p5lg8jnx8zn241khwxph3xmv5vjwh-cppcheck-1.82-man...
/nix/store/klfqwbh75zch4zzdbwdyvk9qhgf28sln-cppcheck-1.82
```
