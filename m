From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 24 Mar 2020 17:58:21 +0000
Message-ID: <78648.c603410993@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-603410993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need `/etc/skel`? We could also just specify a directory in the Nix store to use as a skeleton.

I think it would be a good idea to have an improved feature, but I think the scope of the PR was to be `/etc/skel` support in NixOS. 

> BTW uncommon abbreviations like "skel" should be avoided in favour of "skeleton" or "template" or whatever.

I think the abbreviation is what it's widely referred to http://www.linfo.org/etc_skel.html.
Though I could agree that `copySkel` doesn't really stick out to what this thing does. And it still gets implicitly enabled with `createHome`.
