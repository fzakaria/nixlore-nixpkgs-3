From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termite: 15, minor patch follow-up
Date: Thu, 16 May 2019 00:45:20 +0000
Message-ID: <61572.r238134692@nixpkgs.nixlore.dev>
In-Reply-To: <61572@nixpkgs.nixlore.dev>
References: <61572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61572#pullrequestreview-238134692
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the following, and launched a terminal from `./result`. Seems legit:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/dtzWill/nixpkgs/archive/update/termite-15.tar.gz"; }) {}; pkgs.termite)'
```

Reviewed-by: endgame <endgame@users.noreply.github.com>
