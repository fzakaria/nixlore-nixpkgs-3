From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocurl: 0.8.0 -> 0.8.1
Date: Tue, 15 May 2018 16:28:14 +0000
Message-ID: <40475.c389229696@nixpkgs.nixlore.dev>
In-Reply-To: <40475@nixpkgs.nixlore.dev>
References: <40475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40475#issuecomment-389229696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40475&attempt_id=dbb28938-2f55-4518-a7a2-8e16f20a41c3)

Attempted: ocamlPackages.ocurl

Partial log (click to expand)
```
Installed /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1/lib/ocaml/4.05.0/site-lib/curl/META
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1
shrinking /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1/lib/ocaml/4.05.0/site-lib/curl/curl.cmxs
shrinking /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1/lib/ocaml/4.05.0/site-lib/curl/dllcurl-helper.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1/lib
patching script interpreter paths in /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1
checking for references to /build in /nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1...
/nix/store/g76kv7vaw650ibv0rv7544biwpzrdisw-ocurl-0.8.1
```
