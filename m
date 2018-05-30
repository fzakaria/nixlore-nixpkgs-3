From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Wed, 30 May 2018 15:18:21 +0000
Message-ID: <41261.c393202531@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-393202531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41261&attempt_id=a67568e8-019c-4ca0-a436-e3f86022d87d)

Attempted: mininet

Partial log (click to expand)
```
gzipping man pages under /nix/store/l8bgjpic0alb6v514ahq37wa07ywacdd-mininet-2.2.2/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8bgjpic0alb6v514ahq37wa07ywacdd-mininet-2.2.2/bin
patching script interpreter paths in /nix/store/l8bgjpic0alb6v514ahq37wa07ywacdd-mininet-2.2.2
checking for references to /build in /nix/store/l8bgjpic0alb6v514ahq37wa07ywacdd-mininet-2.2.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/1id8gxz8rjhn9gglbl16b2z9xw7y5axm-mininet-2.2.2-py
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1id8gxz8rjhn9gglbl16b2z9xw7y5axm-mininet-2.2.2-py/lib  /nix/store/1id8gxz8rjhn9gglbl16b2z9xw7y5axm-mininet-2.2.2-py/bin
patching script interpreter paths in /nix/store/1id8gxz8rjhn9gglbl16b2z9xw7y5axm-mininet-2.2.2-py
checking for references to /build in /nix/store/1id8gxz8rjhn9gglbl16b2z9xw7y5axm-mininet-2.2.2-py...
```
