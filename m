From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language-puppet-1.2 Hydra build request
Date: Sun, 07 Aug 2016 15:19:18 +0000
Message-ID: <14929.c238088309@nixpkgs.nixlore.dev>
In-Reply-To: <14929@nixpkgs.nixlore.dev>
References: <14929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14929#issuecomment-238088309
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`language-puppet-1.2` is now in `stackage-nightly`.

I have tested it using `nix-shell -p language-puppet` and the build passes.

@peti  does it need to be added in `haskell-modules/configuration-common.nix` so it is cached ? I would like to switch our internal sharing of this tool from `docker` to `nix` and caching the binary would ease that.
