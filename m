From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.9.7
Date: Thu, 17 May 2018 15:36:39 +0000
Message-ID: <40512.c389910478@nixpkgs.nixlore.dev>
In-Reply-To: <40512@nixpkgs.nixlore.dev>
References: <40512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40512#issuecomment-389910478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40512&attempt_id=021f1149-50f0-4ed0-bc4a-7c8730aac4b4)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g80532irzxv9blr1fyw3ykp0bxlayh5h-kubernetes-1.9.7-man
checking for references to /build in /nix/store/g80532irzxv9blr1fyw3ykp0bxlayh5h-kubernetes-1.9.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ph3nq71k77y4j2zi58mw2m7rb9b5fcry-kubernetes-1.9.7-pause
shrinking /nix/store/ph3nq71k77y4j2zi58mw2m7rb9b5fcry-kubernetes-1.9.7-pause/bin/pause
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ph3nq71k77y4j2zi58mw2m7rb9b5fcry-kubernetes-1.9.7-pause/bin
patching script interpreter paths in /nix/store/ph3nq71k77y4j2zi58mw2m7rb9b5fcry-kubernetes-1.9.7-pause
checking for references to /build in /nix/store/ph3nq71k77y4j2zi58mw2m7rb9b5fcry-kubernetes-1.9.7-pause...
/nix/store/sw0liaqgdaw6c89ws99pcq1ra5bs4pyp-kubernetes-1.9.7
```
