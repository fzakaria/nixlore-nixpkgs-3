From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Fri, 09 Aug 2019 04:14:01 +0000
Message-ID: <61682.c519770316@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-519770316
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered a new odd nuance of this, where overriding it in an overlay _does_ have an effect: https://github.com/nh2/static-haskell-nix/blob/9a3e919a91e98a66e749a8aa9bdd2c353f210e57/survey/default.nix#L523-L532

If anybody understands what's going on there, please let me know!
