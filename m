From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.63.0 -> 0.64.0
Date: Fri, 11 May 2018 11:37:51 +0000
Message-ID: <40327.c388339344@nixpkgs.nixlore.dev>
In-Reply-To: <40327@nixpkgs.nixlore.dev>
References: <40327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40327#issuecomment-388339344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40327&attempt_id=fee30aeb-80c2-4448-b29d-7ee7df9b4d84)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/6acxxjiawywkry256piddiskp13j1kl2-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym8bkj6ixadzpcwxp7az821cwvwfxzpw-poppler-utils-0.64.0/lib  /nix/store/ym8bkj6ixadzpcwxp7az821cwvwfxzpw-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/ym8bkj6ixadzpcwxp7az821cwvwfxzpw-poppler-utils-0.64.0
checking for references to /build in /nix/store/ym8bkj6ixadzpcwxp7az821cwvwfxzpw-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/lyp1ngqhrnzmhlgwgv8z2jq75l9swrvs-poppler-utils-0.64.0-dev
strip is /nix/store/6acxxjiawywkry256piddiskp13j1kl2-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyp1ngqhrnzmhlgwgv8z2jq75l9swrvs-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/lyp1ngqhrnzmhlgwgv8z2jq75l9swrvs-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/lyp1ngqhrnzmhlgwgv8z2jq75l9swrvs-poppler-utils-0.64.0-dev...
/nix/store/ym8bkj6ixadzpcwxp7az821cwvwfxzpw-poppler-utils-0.64.0
```
