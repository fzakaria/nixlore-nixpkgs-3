From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Sun, 11 Nov 2018 16:57:54 +0000
Message-ID: <49733.c437686183@nixpkgs.nixlore.dev>
In-Reply-To: <49733@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#issuecomment-437686183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49733&attempt_id=d6da0c70-fe31-41e2-a73f-87523e5e914a)

Attempted: ocamlPackages.checkseum

Partial log (click to expand)
```
shrinking /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/c/checkseum_c.cmxs
shrinking /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/lib/ocaml/4.06.1/site-lib/checkseum/laolao/laolao.cmxs
shrinking /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/bin/crc32
shrinking /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/bin/crc32c
shrinking /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/bin/adler32
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/lib  /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3/bin
patching script interpreter paths in /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3
checking for references to /build in /nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3...
/nix/store/b2sglpb3p1xn75zx78madc1i81kk5wk4-ocaml4.06.1-checkseum-0.0.3
```
