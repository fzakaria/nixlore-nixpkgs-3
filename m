From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Fri, 27 Mar 2020 21:30:53 +0000
Message-ID: <83104.c605323604@nixpkgs.nixlore.dev>
In-Reply-To: <83104@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#issuecomment-605323604
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen thanks for the review :) fixed all your points.

I also changed `system` and `systems` to default to `builtins.currentSystem` if neither are set, that seems to be a reasonable default.
