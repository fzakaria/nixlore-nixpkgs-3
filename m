From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocurl: 0.8.0 -> 0.8.1
Date: Tue, 15 May 2018 16:51:04 +0000
Message-ID: <40475.c389236816@nixpkgs.nixlore.dev>
In-Reply-To: <40475@nixpkgs.nixlore.dev>
References: <40475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40475#issuecomment-389236816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40475&attempt_id=62d3e06f-da01-4861-9ddb-790f4ff2189f)

Attempted: libbap

Partial log (click to expand)
```
install -m644 _build/bap/libbap.so /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01/lib/
install -m644 _build/bap/generated/bap.h /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01/include/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01
shrinking /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01/lib/libbap.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01/lib
patching script interpreter paths in /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01
checking for references to /build in /nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01...
/nix/store/jjrj016gbglsn6lzg5laa482s0f7j0gq-libbap-master-2018-03-01
```
