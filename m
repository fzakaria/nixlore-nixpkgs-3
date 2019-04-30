From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Significant number of Haskell packages unnecessarily marked as broken in 19.03
Date: Tue, 30 Apr 2019 09:55:17 +0000
Message-ID: <59409.c487893561@nixpkgs.nixlore.dev>
In-Reply-To: <59409@nixpkgs.nixlore.dev>
References: <59409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59409#issuecomment-487893561
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peti How do patches get created? I think they may be causing some of the packages to get marked as broken when they are not.
> 
> For example, in unstable, `beam-core-0.8.0.0` is marked as broken. However if you override it and set `broken=true; patches=[];` it builds just fine.

These patches were added by @endgame in https://github.com/NixOS/nixpkgs/pull/53680.
