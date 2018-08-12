From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.3 -> 1.5.0 [backport to stable]
Date: Sun, 12 Aug 2018 18:32:28 +0000
Message-ID: <44940.c412362657@nixpkgs.nixlore.dev>
In-Reply-To: <44940@nixpkgs.nixlore.dev>
References: <44940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44940#issuecomment-412362657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44940&attempt_id=2f2894de-9b29-4afe-95e1-9fd9ae31ca14)

Attempted: gitea

Partial log (click to expand)
```
checking for references to /build in /nix/store/q189vhp21anfrnl9g70csdkyfp72iqg9-gitea-1.5.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/zb822pxf649y2zlfk22kfncds484q08v-gitea-1.5.0
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zb822pxf649y2zlfk22kfncds484q08v-gitea-1.5.0
checking for references to /build in /nix/store/zb822pxf649y2zlfk22kfncds484q08v-gitea-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/arbcix1310x5xxn3crj6djv8b912d95h-gitea-1.5.0-data
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/arbcix1310x5xxn3crj6djv8b912d95h-gitea-1.5.0-data
checking for references to /build in /nix/store/arbcix1310x5xxn3crj6djv8b912d95h-gitea-1.5.0-data...
/nix/store/q189vhp21anfrnl9g70csdkyfp72iqg9-gitea-1.5.0-bin
```
