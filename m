From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 19:26:32 +0000
Message-ID: <41352.c393985354@nixpkgs.nixlore.dev>
In-Reply-To: <41352@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#issuecomment-393985354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41352&attempt_id=79c9bd6f-47c5-484a-a375-3ae7c1e2da92)

Attempted: dep2nix

Partial log (click to expand)
```
shrinking /nix/store/ir3kq375kp8rqn4ii081xfwqpcj5sp5s-dep2nix-0.0.1-bin/bin/dep2nix
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir3kq375kp8rqn4ii081xfwqpcj5sp5s-dep2nix-0.0.1-bin/bin
patching script interpreter paths in /nix/store/ir3kq375kp8rqn4ii081xfwqpcj5sp5s-dep2nix-0.0.1-bin
checking for references to /build in /nix/store/ir3kq375kp8rqn4ii081xfwqpcj5sp5s-dep2nix-0.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/322d05arj3ms385hcy8b4s3h1gzln6h6-dep2nix-0.0.1
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/322d05arj3ms385hcy8b4s3h1gzln6h6-dep2nix-0.0.1
checking for references to /build in /nix/store/322d05arj3ms385hcy8b4s3h1gzln6h6-dep2nix-0.0.1...
/nix/store/ir3kq375kp8rqn4ii081xfwqpcj5sp5s-dep2nix-0.0.1-bin
```
