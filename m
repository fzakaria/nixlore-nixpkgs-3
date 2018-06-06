From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.2.3 -> 6.2.4
Date: Wed, 06 Jun 2018 08:26:33 +0000
Message-ID: <41547.c394986142@nixpkgs.nixlore.dev>
In-Reply-To: <41547@nixpkgs.nixlore.dev>
References: <41547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41547#issuecomment-394986142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41547&attempt_id=6bdf9005-baf6-428a-bfb0-880563f519fe)

Attempted: libpqxx

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4
shrinking /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4/lib/libpqxx-6.2.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4/lib  /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4/bin
patching script interpreter paths in /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4
/nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q2lfjg5zsjhicz6mm3m0iqkpdvgq5caa-libpqxx-6.2.4...
```
