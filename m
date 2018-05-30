From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: 0.9.8 -> 0.9.9
Date: Wed, 30 May 2018 22:20:35 +0000
Message-ID: <41267.c393338458@nixpkgs.nixlore.dev>
In-Reply-To: <41267@nixpkgs.nixlore.dev>
References: <41267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41267#issuecomment-393338458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41267&attempt_id=8fa4ee57-5eb0-43a3-a85a-510d18ee2437)

Attempted: khal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9/lib  /nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9/bin
patching script interpreter paths in /nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9
checking for references to /build in /nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9...
wrapping `/nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9/bin/khal'...
wrapping `/nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9/bin/ikhal'...
running install tests
/nix/store/wkssgwwqyffwnf7c8p1zi180xjm256il-khal-0.9.9
```
