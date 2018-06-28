From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.10 -> 3.3.11
Date: Thu, 28 Jun 2018 08:57:25 +0000
Message-ID: <42717.c400963747@nixpkgs.nixlore.dev>
In-Reply-To: <42717@nixpkgs.nixlore.dev>
References: <42717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42717#issuecomment-400963747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42717&attempt_id=60aa60ad-0799-4e94-8bd3-57957b2b8e04)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/bin/arangobench
shrinking /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/bin/arangoimp
shrinking /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/sbin/arangod
gzipping man pages under /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/bin  /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/sbin
patching script interpreter paths in /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11
checking for references to /build in /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11...
moving /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/sbin/* to /nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11/bin
/nix/store/naj61i7k3knl6h4anl6ilar8rsb5q44c-arangodb-3.3.11
```
