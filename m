From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Wed, 27 Sep 2017 22:37:37 +0000
Message-ID: <28033.c332675598@nixpkgs.nixlore.dev>
In-Reply-To: <28033@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#issuecomment-332675598
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait. Are you saying that if I `cabal configure` in `nix-shell` I would
> get something that is un`cabal build`able outside of `nix-shell`?

peti keeps `cabal build` working even outside of nix-shell. This patch here would have (probably) changed that.
