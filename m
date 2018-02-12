From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: init at unstable-2018-02-02
Date: Mon, 12 Feb 2018 03:28:35 +0000
Message-ID: <34830.c364821140@nixpkgs.nixlore.dev>
In-Reply-To: <34830@nixpkgs.nixlore.dev>
References: <34830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34830#issuecomment-364821140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34830&attempt_id=35f94d32-370b-4eb2-a873-44a3769fb81e)

Partial log (click to expand)
```
shrinking /nix/store/mj9szsr7qd8xpp8zq9mcr9l3c8g3fb5b-lego-unstable-2018-02-02-bin/bin/lego
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mj9szsr7qd8xpp8zq9mcr9l3c8g3fb5b-lego-unstable-2018-02-02-bin/bin 
patching script interpreter paths in /nix/store/mj9szsr7qd8xpp8zq9mcr9l3c8g3fb5b-lego-unstable-2018-02-02-bin
checking for references to /tmp/nix-build-lego-unstable-2018-02-02.drv-0 in /nix/store/mj9szsr7qd8xpp8zq9mcr9l3c8g3fb5b-lego-unstable-2018-02-02-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/7c8qknb6xk6cm3zhj5zwcphs44j8676n-lego-unstable-2018-02-02
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7c8qknb6xk6cm3zhj5zwcphs44j8676n-lego-unstable-2018-02-02
checking for references to /tmp/nix-build-lego-unstable-2018-02-02.drv-0 in /nix/store/7c8qknb6xk6cm3zhj5zwcphs44j8676n-lego-unstable-2018-02-02...
/nix/store/mj9szsr7qd8xpp8zq9mcr9l3c8g3fb5b-lego-unstable-2018-02-02-bin
```
