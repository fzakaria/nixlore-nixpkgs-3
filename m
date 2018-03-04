From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: rename maintainers-list.nix into maintainers/maintainer-list.nix
Date: Sun, 04 Mar 2018 04:51:24 +0000
Message-ID: <36275.c370202015@nixpkgs.nixlore.dev>
In-Reply-To: <36275@nixpkgs.nixlore.dev>
References: <36275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36275#issuecomment-370202015
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated a bit. Why? Because `find . -iname '*-list*.nix'` now shows this:

```
./maintainers/maintainer-list.nix
./lib/tests/modules/define-value-list.nix
./nixos/modules/module-list.nix
```
