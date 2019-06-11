From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 11 Jun 2019 10:57:50 +0000
Message-ID: <60788.c500791777@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-500791777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short summary on the status:

- It works. You can run your own instance using my overlay from https://git.pbb.lc/petabyteboy/nixfiles/
- Included tools like tootctl do not work out of the box, but are not strictly needed to run an instance.
- Some more general discussion is needed on the following topics before mastodon can be included in nixpkgs:
  - How do we handle yarn2nix in nixpkgs
  - Do we want to merge this without some solution for yarn.nix and gemset.nix (IFD or recursive nix)
