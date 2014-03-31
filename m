From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Mon, 31 Mar 2014 21:40:27 +0000
Message-ID: <1840.c39145656@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39145656
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `p/stdenv` branch doesn't look too bad on Hydra. Can someone try to restart ghc on i686 (the same OOM problem again). The remaining few failures look also mostly transient, except for ghc on darwin, where I don't see how the branch could introduce such an error http://hydra.nixos.org/build/9884584/nixlog/1/tail-reload

There's still no problem in including this before 14.04, right?
