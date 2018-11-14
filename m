From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Wed, 14 Nov 2018 23:13:24 +0000
Message-ID: <50371.c438854458@nixpkgs.nixlore.dev>
In-Reply-To: <50371@nixpkgs.nixlore.dev>
References: <50371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50371#issuecomment-438854458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50371&attempt_id=428a507c-46c3-45e4-96bc-8ab27d223edb)

Attempted: dash, lkproof, mysql, pgf, pgfplots, pyIRCt, pyMAILt

The following builds were skipped because they don't evaluate on x86_64-darwin: obexd, pgtap, samba3

Partial log (click to expand)
```
copying path '/nix/store/gpcb20p3y3lxmp6xq24rm0i5i6mzvcxz-pyIRCt-0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/jgl40bvyf6y74accm84l2dimxbk1xf97-pyMAILt-20090101' from 'https://cache.nixos.org'...
copying path '/nix/store/cjx9pkhkjwsjqj05ylfg51w5wh1aq55j-pgfplots-1.5.1' from 'https://cache.nixos.org'...
/nix/store/j9rsf4acr7yc56621c86pg1nwyc334s9-dash-0.5.10.2
/nix/store/qd4w7yx5k75wj1pgr9006z43g6y036d8-lkproof-3.1
/nix/store/av5d31dbx0prfa5jl5izx6vnv3z4y79r-mariadb-10.2.17
/nix/store/9kvgvh1wphg1n0w09fdsf7qi2kaakfbq-pgf-2.00
/nix/store/cjx9pkhkjwsjqj05ylfg51w5wh1aq55j-pgfplots-1.5.1
/nix/store/gpcb20p3y3lxmp6xq24rm0i5i6mzvcxz-pyIRCt-0.4
/nix/store/jgl40bvyf6y74accm84l2dimxbk1xf97-pyMAILt-20090101
```
