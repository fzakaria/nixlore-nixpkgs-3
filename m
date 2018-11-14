From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Wed, 14 Nov 2018 06:55:32 +0000
Message-ID: <49733.c438557961@nixpkgs.nixlore.dev>
In-Reply-To: <49733@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#issuecomment-438557961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49733&attempt_id=b302a430-4eef-4290-a118-ddb45034681e)

Attempted: ocamlPackages.checkseum

Partial log (click to expand)
```
                 ^^^^^^^^^^^
Error: Library "checkseum.c" not found.
Hint: try: dune external-lib-deps --missing @@default
File "bin/dune", line 11, characters 12-23:
11 |  (libraries checkseum.c common rresult fmt cmdliner))
                 ^^^^^^^^^^^
Error: Library "checkseum.c" not found.
Hint: try: dune external-lib-deps --missing @@default
builder for '/nix/store/7acqs539gclcpgvy8k46b17nm47jcgry-ocaml4.06.1-checkseum-0.0.3.drv' failed with exit code 1
error: build of '/nix/store/7acqs539gclcpgvy8k46b17nm47jcgry-ocaml4.06.1-checkseum-0.0.3.drv' failed
```
