From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.03.06 -> 18.05.08
Date: Mon, 21 May 2018 19:06:47 +0000
Message-ID: <40887.c390751686@nixpkgs.nixlore.dev>
In-Reply-To: <40887@nixpkgs.nixlore.dev>
References: <40887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40887#issuecomment-390751686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40887&attempt_id=ff404648-ce46-47f5-b2fc-a70bb33e12ed)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08
shrinking /nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08/bin/.shotcut-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08/bin
patching script interpreter paths in /nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08
checking for references to /build in /nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/xnfmhzv7b4jpz9lnsli7xcp9id6liir3-shotcut-18.05.08
```
