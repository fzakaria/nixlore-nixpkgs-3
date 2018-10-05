From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envsubst: init at 1.1.0
Date: Fri, 05 Oct 2018 06:55:12 +0000
Message-ID: <47693.c427264689@nixpkgs.nixlore.dev>
In-Reply-To: <47693@nixpkgs.nixlore.dev>
References: <47693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47693#issuecomment-427264689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47693&attempt_id=ece19744-be53-45db-ac48-1d7d1d0ba67d)

Attempted: envsubst

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin
shrinking /nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin/bin/envsubst
cannot find section .dynamic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin/bin
patching script interpreter paths in /nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin
checking for references to /build in /nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin...
cannot find section .dynamic
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/hva0v0n9jjdimzaava0wc6p04qdh8xd3-envsubst-1.1.0-bin
```
