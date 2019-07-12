From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 12 Jul 2019 12:36:29 +0000
Message-ID: <43795.c510870352@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-510870352
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents: in [deckdeckgo](https://github.com/deckgo/deckdeckgo/) we got from 30MB for a dynamically linked executable to ~ 3MB with the static-haskell-nix approach. Quite an improvement 👍
