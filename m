From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spring: Fixed compiling and version bump
Date: Mon, 28 May 2018 22:16:33 +0000
Message-ID: <41153.c392610884@nixpkgs.nixlore.dev>
In-Reply-To: <41153@nixpkgs.nixlore.dev>
References: <41153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41153#issuecomment-392610884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41153&attempt_id=7c1c6d05-ae00-4641-b650-ce479104a90a)

Attempted: spring

Partial log (click to expand)
```
shrinking /nix/store/fyxdhqjc2pnxa35r9g9qjprb2ddgkwq9-openjdk-8u172b11-jre/lib/openjdk/jre/lib/jexec
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyxdhqjc2pnxa35r9g9qjprb2ddgkwq9-openjdk-8u172b11-jre/lib  /nix/store/fyxdhqjc2pnxa35r9g9qjprb2ddgkwq9-openjdk-8u172b11-jre/bin
patching script interpreter paths in /nix/store/fyxdhqjc2pnxa35r9g9qjprb2ddgkwq9-openjdk-8u172b11-jre
checking for references to /build in /nix/store/fyxdhqjc2pnxa35r9g9qjprb2ddgkwq9-openjdk-8u172b11-jre...
not an ELF executable
not an ELF executable
not an ELF executable
cannot build derivation '/nix/store/lhql8r560rfhn90sichldasp4myabq3m-spring-104.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lhql8r560rfhn90sichldasp4myabq3m-spring-104.0.drv' failed
```
