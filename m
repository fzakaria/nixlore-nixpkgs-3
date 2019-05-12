From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Sun, 12 May 2019 23:44:35 +0000
Message-ID: <61114.r236442405@nixpkgs.nixlore.dev>
In-Reply-To: <61114@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#pullrequestreview-236442405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome. Thanks for the work.

- I think `ruby-packages.nix` would make more sense as `pkgs/development/ruby-modules/with-packages/gemset.nix`.

- Do we really have to expose a top-level attribute to get hydra to build the gems? That’s annoying…
