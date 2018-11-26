From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Mon, 26 Nov 2018 03:44:09 +0000
Message-ID: <50955.c441510654@nixpkgs.nixlore.dev>
In-Reply-To: <50955@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#issuecomment-441510654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50955&attempt_id=5ee8666d-bf93-4803-9963-5574925866ce)

Attempted: sqlite-web

Partial log (click to expand)
```
Successfully installed sqlite-web-0.3.5
/build/sqlite-web-0.3.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5/lib  /nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5/bin
patching script interpreter paths in /nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5
checking for references to /build in /nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5...
wrapping `/nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5/bin/sqlite_web'...
/nix/store/zfr6jzz5md6q5gml3h94ichav4wsdss3-sqlite-web-0.3.5
```
