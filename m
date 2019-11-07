From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hapistrano: fix broken package
Date: Thu, 07 Nov 2019 20:43:52 +0000
Message-ID: <72988.r313623406@nixpkgs.nixlore.dev>
In-Reply-To: <72988@nixpkgs.nixlore.dev>
References: <72988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72988#pullrequestreview-313623406
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@cptrodolfox Thanks for sending this fix.

Aside from the one comment below, you'll also have to modify the `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` file to mark `hapistrano` as non-broken.

Here's a video explaining how to do that:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968
