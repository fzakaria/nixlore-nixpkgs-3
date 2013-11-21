From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Thu, 21 Nov 2013 15:43:48 +0000
Message-ID: <1240.c28994866@nixpkgs.nixlore.dev>
In-Reply-To: <1240@nixpkgs.nixlore.dev>
References: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240#issuecomment-28994866
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did use `ghcWithPackages (hs: with hs; [xmonad])`, so it's ok that I only see packages from xmonad :) (I should have mentioned that). (I can of course also see xmonad's dependencies). So everything should be ok?
