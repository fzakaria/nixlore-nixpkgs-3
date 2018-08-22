From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix hwloc NUMA cpu allocation capability
Date: Wed, 22 Aug 2018 21:48:56 +0000
Message-ID: <45459.c415192465@nixpkgs.nixlore.dev>
In-Reply-To: <45459@nixpkgs.nixlore.dev>
References: <45459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45459#issuecomment-415192465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45459&attempt_id=75bb2463-bd0d-485b-8c7f-65b600580f66)

Attempted: openmpi

Partial log (click to expand)
```
  /nix/store/84y0w5a2y9da96yxnag8lrlhcmll012w-libmpc-1.1.0
  /nix/store/cni9w7gagyfzy7bn866f8203207p5j3n-gfortran-wrapper-7.3.0
  /nix/store/nrisvk8yqpzqgsbqwkmgj3lxkmmcnjs4-openmpi-3.1.0
  /nix/store/ygkghvq8ixd8y1f6wxwddl0rha343c50-gfortran-7.3.0
copying path '/nix/store/23p5nqp7a6kcckz9ax0b7v4hx8gs2rih-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/84y0w5a2y9da96yxnag8lrlhcmll012w-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ygkghvq8ixd8y1f6wxwddl0rha343c50-gfortran-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cni9w7gagyfzy7bn866f8203207p5j3n-gfortran-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nrisvk8yqpzqgsbqwkmgj3lxkmmcnjs4-openmpi-3.1.0' from 'https://cache.nixos.org'...
/nix/store/nrisvk8yqpzqgsbqwkmgj3lxkmmcnjs4-openmpi-3.1.0
```
