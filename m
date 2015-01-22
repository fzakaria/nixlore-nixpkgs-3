From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC in nix-shell --pure still picks up ~/.ghc related files
Date: Thu, 22 Jan 2015 21:48:41 +0000
Message-ID: <2851.c71105849@nixpkgs.nixlore.dev>
In-Reply-To: <2851@nixpkgs.nixlore.dev>
References: <2851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2851#issuecomment-71105849
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some command line flag or an environment variable that we can set to tell `ghc` to ignore ~/.ghc?

We can always set `$HOME` to some random value, of course, but maybe that's too intrusive?
