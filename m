From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: 0.16.0 -> 0.20.0
Date: Thu, 04 Apr 2019 22:48:53 +0000
Message-ID: <58986.c480090696@nixpkgs.nixlore.dev>
In-Reply-To: <58986@nixpkgs.nixlore.dev>
References: <58986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58986#issuecomment-480090696
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on NixOS using `nix build '(with import (builtins.fetchTarball { url = "https://github.com/nicknovitski/nixpkgs/archive/patch-4.tar.gz"; }) {}; pkgs.govc)'`. Didn't test actual commands.
