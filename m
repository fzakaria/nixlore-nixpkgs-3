From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docui: init at 1.0.3
Date: Wed, 01 May 2019 14:39:45 +0000
Message-ID: <60616.r232597704@nixpkgs.nixlore.dev>
In-Reply-To: <60616@nixpkgs.nixlore.dev>
References: <60616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60616#pullrequestreview-232597704
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Normally we split the addition of a maintainer into a separate commit.

When building:
```
hash mismatch in fixed-output derivation '/nix/store/fp6qf0zkpdpk4j99pv1fd01zxziww7hv-docui-1.0.3-go-modules':
  wanted: sha256:0qxlrjwngqr1yb29jd5wkd3b9c5igdii9s6cqy3grdz90flfk1av
  got:    sha256:1qma9bnd4k594cr5dcv74xns53mhfyl4jsm01chf85dxywjjd9vd
cannot build derivation '/nix/store/l08nbnn7km4grkl224b5isjxr5abrpj1-docui-1.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3hjsjbax7l5f23xbi3jb989d8g5fc1gf-env.drv': 1 dependencies couldn't be built
```
so check your hashes.
