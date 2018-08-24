From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.1 -> 4.14.2
Date: Fri, 24 Aug 2018 02:59:47 +0000
Message-ID: <45535.c415636393@nixpkgs.nixlore.dev>
In-Reply-To: <45535@nixpkgs.nixlore.dev>
References: <45535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45535#issuecomment-415636393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45535&attempt_id=82f8ed19-3ea9-413c-acb3-715372cc7167)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/7851hagnpw3s9gkqi82ib2323fqv1j1q-rpm-4.14.2-dev/lib
patching script interpreter paths in /nix/store/7851hagnpw3s9gkqi82ib2323fqv1j1q-rpm-4.14.2-dev
checking for references to /build in /nix/store/7851hagnpw3s9gkqi82ib2323fqv1j1q-rpm-4.14.2-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4397ns7km7xfn5smlw8yf1qanfprlg5j-rpm-4.14.2-man
gzipping man pages under /nix/store/4397ns7km7xfn5smlw8yf1qanfprlg5j-rpm-4.14.2-man/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4397ns7km7xfn5smlw8yf1qanfprlg5j-rpm-4.14.2-man
checking for references to /build in /nix/store/4397ns7km7xfn5smlw8yf1qanfprlg5j-rpm-4.14.2-man...
/nix/store/f7zfw68i8ayj9jxgfhg92vzw4z74npgy-rpm-4.14.2
```
