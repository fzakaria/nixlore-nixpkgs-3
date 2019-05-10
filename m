From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Fri, 10 May 2019 00:12:28 +0000
Message-ID: <61206.r235879071@nixpkgs.nixlore.dev>
In-Reply-To: <61206@nixpkgs.nixlore.dev>
References: <61206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61206#pullrequestreview-235879071
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine on my machine with:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/dapphub/nixpkgs/archive/solc-0.5.8.tar.gz"; }) {}; pkgs.solc)'
```

It seems to run ok (at least `solc --help`); I don't know solidity so I don't have a good test to run.

Reviewed-by: endgame <endgame@users.noreply.github.com>
