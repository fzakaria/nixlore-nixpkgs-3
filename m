From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.14 -> 0.9.15
Date: Wed, 03 Apr 2019 02:49:52 +0000
Message-ID: <58882.c479310471@nixpkgs.nixlore.dev>
In-Reply-To: <58882@nixpkgs.nixlore.dev>
References: <58882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58882#issuecomment-479310471
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine with `nix build '(with import (builtins.fetchTarball { url = "https://github.com/r-ryantm/nixpkgs/archive/auto-update/smenu.tar.gz"; }) {}; pkgs.smenu)'` and seems to run OK. I can generate a menu and it seems to work. Not sure if Matthias has stricter tests in mind.
