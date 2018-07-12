From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.5 -> 0.1.7 (noop), cleanup a bit to modern style
Date: Thu, 12 Jul 2018 22:51:11 +0000
Message-ID: <43441.c404674781@nixpkgs.nixlore.dev>
In-Reply-To: <43441@nixpkgs.nixlore.dev>
References: <43441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43441#issuecomment-404674781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43441&attempt_id=fa9c551a-3fbc-46b3-9908-d329ddbe02cb)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/bin/yices-smt
shrinking /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/bin/yices-sat
shrinking /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/bin/yices
shrinking /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/bin/yices-smt2
shrinking /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/lib/libyices.so.2.6.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/lib  /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0/bin
patching script interpreter paths in /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0
checking for references to /build in /nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0...
/nix/store/hb26s74cdnjzv8n0jgv0z4qa2yidr357-yices-2.6.0
```
