From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Tue, 18 Jun 2019 10:38:12 +0000
Message-ID: <43795.c503048915@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-503048915
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now made an [OpenCollective page for static-haskell-nix](https://opencollective.com/static-haskell-nix) to try and crowd-fund a ~28 EUR/month dedicated build server.

@nmattia had already contributed a CircleCI config, but Circle's free build machine is pretty slow and it cannot point out as cleanly which packages failed as e.g. Hydra can.
