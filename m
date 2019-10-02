From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sourcehut.*: 2019.10.02
Date: Wed, 02 Oct 2019 19:21:27 +0000
Message-ID: <70255.c537641109@nixpkgs.nixlore.dev>
In-Reply-To: <70255@nixpkgs.nixlore.dev>
References: <70255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70255#issuecomment-537641109
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review reports:
```
hash mismatch in fixed-output derivation '/nix/store/yh6zl469vskrayxbh6c02r8rmbc9rv33-aaeb7076e5acb045880b46155014c0640624797e.patch':
  wanted: sha256:0r6g6pvb39vzci8g67mv9rlrvavqvfz6vlv8988wv53bpz1mss3p
  got:    sha256:0l420cmk7469wgb1xq2rxinvja1f2brb5cm4smj2s2wqgymbrf6h
cannot build derivation '/nix/store/nmacmyvndqib53khgzy2w0pvknv8mnjx-python3.7-asyncpg-0.18.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ppps8jbsnfkibvnvrsnw89w4b6m5ab3g-python3.7-listssrht-0.38.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v16x8ra446rbv0zkarhqq0kr0mwx598b-env.drv': 1 dependencies couldn't be built
[30 built (1 failed), 313 copied (1295.8 MiB), 288.8 MiB DL]
error: build of '/nix/store/v16x8ra446rbv0zkarhqq0kr0mwx598b-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70255
1 package failed to build:
sourcehut.listssrht

9 package were build:
sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.python sourcehut.todosrht
```
