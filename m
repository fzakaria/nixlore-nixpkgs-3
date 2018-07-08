From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.vobject: 0.9.5 -> 0.9.6
Date: Sun, 08 Jul 2018 11:17:46 +0000
Message-ID: <43201.c403280508@nixpkgs.nixlore.dev>
In-Reply-To: <43201@nixpkgs.nixlore.dev>
References: <43201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43201#issuecomment-403280508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43201&attempt_id=225a8e51-f6c2-4bc6-8239-46854fefde38)

Attempted: papis, radicale

Partial log (click to expand)
```
copying path '/nix/store/0hjy4gr38h1pp0lgd3ywlmnwm14rcxl2-python3.6-urllib3-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/67awl27yn1888asbxbmfl266rrxxdxkk-python3.6-requests-2.19.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sgpiklzwr9b2w77xc8fywmwjdkinw0f9-radicale-2.1.9' from 'https://cache.nixos.org'...
copying path '/nix/store/3f1fw4wk38nlmfjgscdawx6fv9s155sw-python3.6-habanero-0.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jqjx17nf8bh7kma96vjbb2mz4iv81c4s-python3.6-pylibgen-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sb461p1qb2zq1f6k8jwc2qfak9wx08x0-python3.6-requests-toolbelt-0.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6fkrw3bd4idx4ww5fh33wmcn9rd7dchy-python3.6-argcomplete-1.9.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q5nvy423j50vyaxqq7wwk9n07dqppz42-python3.6-prompt_toolkit-1.0.15' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/lrnvfpq1r7ai86khzx786g0drvlzcf7l-papis-0.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/lrnvfpq1r7ai86khzx786g0drvlzcf7l-papis-0.6.drv' failed
```
