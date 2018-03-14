From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix darwin build
Date: Wed, 14 Mar 2018 18:41:34 +0000
Message-ID: <37000.c373132187@nixpkgs.nixlore.dev>
In-Reply-To: <37000@nixpkgs.nixlore.dev>
References: <37000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37000#issuecomment-373132187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37000&attempt_id=fb1f6acb-a5df-4a9b-914b-4373b4f1eec6)

Attempted: glm

Partial log (click to expand)
```
Patching '/nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5/lib/pkgconfig/glm.pc' includedir to output /nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5
shrinking RPATHs of ELF executables and libraries in /nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5/lib 
patching script interpreter paths in /nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5
checking for references to /tmp/nix-build-glm-0.9.8.5.drv-0 in /nix/store/dhz8m6was22w9igi51c2m8z8qh2mp5zq-glm-0.9.8.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/90a99v2lfgga6487vgy98s735sv65plp-glm-0.9.8.5-doc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/90a99v2lfgga6487vgy98s735sv65plp-glm-0.9.8.5-doc
checking for references to /tmp/nix-build-glm-0.9.8.5.drv-0 in /nix/store/90a99v2lfgga6487vgy98s735sv65plp-glm-0.9.8.5-doc...
```
