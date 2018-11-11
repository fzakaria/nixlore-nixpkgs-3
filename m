From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CGROUP_HUGETLB, CGROUP_PERF, CGROUP_RDMA
Date: Sun, 11 Nov 2018 08:25:29 +0000
Message-ID: <50225.c437652001@nixpkgs.nixlore.dev>
In-Reply-To: <50225@nixpkgs.nixlore.dev>
References: <50225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50225#issuecomment-437652001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50225&attempt_id=e38daee6-bbe1-4b52-8bb0-a1784f95df42)

Attempted: linux

Partial log (click to expand)
```
warning: unused option: RUNTIME_TESTING_MENU
warning: unused option: USB_DEBUG
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x9shjj6p1ifsnaq9xal9g80zl5r5ic5f-linux-config-4.14.79
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x9shjj6p1ifsnaq9xal9g80zl5r5ic5f-linux-config-4.14.79
checking for references to /build in /nix/store/x9shjj6p1ifsnaq9xal9g80zl5r5ic5f-linux-config-4.14.79...
cannot build derivation '/nix/store/pgvk1skc10ra55l60s2js6ygn8fivkqp-linux-4.14.79.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pgvk1skc10ra55l60s2js6ygn8fivkqp-linux-4.14.79.drv' failed
```
