From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.1 -> 0.23.2
Date: Thu, 11 Apr 2019 01:46:00 +0000
Message-ID: <59246.c481933443@nixpkgs.nixlore.dev>
In-Reply-To: <59246@nixpkgs.nixlore.dev>
References: <59246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59246#issuecomment-481933443
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on my nixos machine with `nix build '(with import (builtins.fetchTarball { url = "https://github.com/lightbulbjim/nixpkgs/archive/crawl.tar.gz"; }) {}; pkgs.crawl)'`.
