From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] xfce: update most packages
Date: Sun, 19 Apr 2020 22:16:05 +0000
Message-ID: <85318.c616233970@nixpkgs.nixlore.dev>
In-Reply-To: <85318@nixpkgs.nixlore.dev>
References: <85318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85318#issuecomment-616233970
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also thing we removed gtk2 from exo already [dd8c333](https://github.com/NixOS/nixpkgs/commit/dd8c3333875784ba32dc83af718c66297c84fbce). gtk2 support is going to be removed anyways IIRC, and we're going to release 20.09 with a new version of XFCE.
> 
> Some XFCE applications and plugins still uses gtk2. Some other core components (`xfce4-panel`, `libxfce4ui`) still enable it for that reason. Why do not enable it too for `exo`, so that some plugins can be built?
> 
> With the next XFCE release we expect the definitive remove of gtk2, though.

Hmm, I guess we can just clean it up when they release.
