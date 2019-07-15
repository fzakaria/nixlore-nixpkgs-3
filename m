From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 3.1.3 -> 3.2
Date: Mon, 15 Jul 2019 10:59:30 +0000
Message-ID: <64786.c511357709@nixpkgs.nixlore.dev>
In-Reply-To: <64786@nixpkgs.nixlore.dev>
References: <64786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64786#issuecomment-511357709
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command builds `feh` without error, and `feh` runs on my machine:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/feh.tar.gz"; }) {}; pkgs.feh)'
```
