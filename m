From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: 1.5.5 -> 1.5.10
Date: Sun, 18 Nov 2018 07:12:03 +0000
Message-ID: <50547.c439672740@nixpkgs.nixlore.dev>
In-Reply-To: <50547@nixpkgs.nixlore.dev>
References: <50547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50547#issuecomment-439672740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50547&attempt_id=89dffcf0-a208-44c3-918c-5fcc6b2fd936)

Attempted: tome4

Partial log (click to expand)
```
cp ../bin/Release/t-engine ../
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10
shrinking /nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10/share/tome4/t-engine
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10/bin
patching script interpreter paths in /nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10
checking for references to /build in /nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10...
/nix/store/bj3j3qbcyc67n20rn9s5qwlarsdc22rf-tome4-1.5.10
```
