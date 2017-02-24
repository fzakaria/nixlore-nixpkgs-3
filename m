From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Fix ManageDocks bug
Date: Fri, 24 Feb 2017 10:33:08 +0000
Message-ID: <22380.c282259316@nixpkgs.nixlore.dev>
In-Reply-To: <22380@nixpkgs.nixlore.dev>
References: <22380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22380#issuecomment-282259316
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best we can do is add `xmonad_0_13_0` to the set of Haskell packages, then let people override `xmonadPackages` (or whatever it's called) to have this be the default version. In the next stable release, we can bump the default version to be 0.13.
