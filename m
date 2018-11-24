From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 00:23:11 +0000
Message-ID: <50976.c441332488@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441332488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=4faf04fb-040b-4896-b284-b67e461b3a7b)

Attempted: slang

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/59nq44126cssddj3qd8aqmaj32y1c64g-slang-2.3.2-man
gzipping man pages under /nix/store/59nq44126cssddj3qd8aqmaj32y1c64g-slang-2.3.2-man/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/59nq44126cssddj3qd8aqmaj32y1c64g-slang-2.3.2-man
checking for references to /build in /nix/store/59nq44126cssddj3qd8aqmaj32y1c64g-slang-2.3.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/6y7bbsjich08iiplg272wdck13z8nlkk-slang-2.3.2-doc
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6y7bbsjich08iiplg272wdck13z8nlkk-slang-2.3.2-doc
checking for references to /build in /nix/store/6y7bbsjich08iiplg272wdck13z8nlkk-slang-2.3.2-doc...
/nix/store/vz0y6yz2kkvpihw9ccwidh9w1vm82qmf-slang-2.3.2
```
