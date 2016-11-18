From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell ReadArgs is broken (encountered when installing ihaskell)
Date: Fri, 18 Nov 2016 06:59:26 +0000
Message-ID: <20515.c261462790@nixpkgs.nixlore.dev>
In-Reply-To: <20515@nixpkgs.nixlore.dev>
References: <20515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20515#issuecomment-261462790
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think somebody else got around this by jailbreaking the package, that can be done by adding an override to `pkgs/development/haskell-modules/configuration-common.nix`
