From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.2 -> 7.6.4
Date: Thu, 29 Mar 2018 22:40:06 +0000
Message-ID: <38083.c377394158@nixpkgs.nixlore.dev>
In-Reply-To: <38083@nixpkgs.nixlore.dev>
References: <38083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38083#issuecomment-377394158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38083&attempt_id=cda3c70d-13df-45f9-a42a-45dc1293b598)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/azbilvkw07b8q48k2a30ri3aj2kaif8w-libatomic_ops-7.6.4-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/azbilvkw07b8q48k2a30ri3aj2kaif8w-libatomic_ops-7.6.4-dev/lib
patching script interpreter paths in /nix/store/azbilvkw07b8q48k2a30ri3aj2kaif8w-libatomic_ops-7.6.4-dev
checking for references to /build in /nix/store/azbilvkw07b8q48k2a30ri3aj2kaif8w-libatomic_ops-7.6.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lyq8pjvrqqwgx7rman7nn82q9rrqbi8x-libatomic_ops-7.6.4-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lyq8pjvrqqwgx7rman7nn82q9rrqbi8x-libatomic_ops-7.6.4-doc
checking for references to /build in /nix/store/lyq8pjvrqqwgx7rman7nn82q9rrqbi8x-libatomic_ops-7.6.4-doc...
/nix/store/9ypqyr5775x4i74xmzsb6d3l3kmjy609-libatomic_ops-7.6.4
```
