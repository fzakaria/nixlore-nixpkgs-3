From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Wed, 15 Aug 2018 18:51:29 +0000
Message-ID: <44904.c413297819@nixpkgs.nixlore.dev>
In-Reply-To: <44904@nixpkgs.nixlore.dev>
References: <44904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44904#issuecomment-413297819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44904&attempt_id=281d3432-716f-4f0d-9287-fc479a819cdc)

Attempted: ldc, dmd, dtools, dub

Partial log (click to expand)
```

Total Test time (real) =  42.98 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q6vnl3bcz52g7yyvmq4rnhwaj5c3nr63-ldcUnittests-1.10.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q6vnl3bcz52g7yyvmq4rnhwaj5c3nr63-ldcUnittests-1.10.0
checking for references to /build in /nix/store/q6vnl3bcz52g7yyvmq4rnhwaj5c3nr63-ldcUnittests-1.10.0...
warning: path '/nix/store/q6vnl3bcz52g7yyvmq4rnhwaj5c3nr63-ldcUnittests-1.10.0' claims to be content-addressed but isn't
error: unexpected end-of-file
```
