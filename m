From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Thu, 28 Jun 2018 20:22:37 +0000
Message-ID: <41722.c401161411@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-401161411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=40465faf-dd2c-47db-ad5d-8fa1deb3079a)

Attempted: hiawatha

Partial log (click to expand)
```
shrinking /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/sbin/cgi-wrapper
shrinking /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/sbin/wigwam
shrinking /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/sbin/hiawatha
gzipping man pages under /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/bin  /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/sbin
patching script interpreter paths in /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1
checking for references to /build in /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1...
moving /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/sbin/* to /nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1/bin
/nix/store/7d8my7pmgqx8dqjxsxp5nnzfccakpib6-hiawatha-10.8.1
```
