From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: update 2018_U1 -> 2018_U3
Date: Mon, 28 May 2018 21:48:00 +0000
Message-ID: <41134.c392608014@nixpkgs.nixlore.dev>
In-Reply-To: <41134@nixpkgs.nixlore.dev>
References: <41134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41134#issuecomment-392608014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41134&attempt_id=555095d0-6bae-46c1-be23-dd820a105ec1)

Attempted: tbb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3
shrinking /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3/lib/libtbbmalloc_proxy.so.2
shrinking /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3/lib/libtbbmalloc.so.2
shrinking /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3/lib/libtbb.so.2
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3/lib
patching script interpreter paths in /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3
checking for references to /build in /nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3...
/nix/store/zw8n387fm7pr49m4xvaqf62smdmbfdy6-tbb-2018_U3
```
