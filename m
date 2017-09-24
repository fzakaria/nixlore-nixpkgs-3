From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: add vyp as maintainer to unmaintained guile modules
Date: Sun, 24 Sep 2017 14:13:32 +0000
Message-ID: <29732.c331712802@nixpkgs.nixlore.dev>
In-Reply-To: <29732@nixpkgs.nixlore.dev>
References: <29732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29732#issuecomment-331712802
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or could probably just update guile-gnome to 2.16.5 which is apparently compatible with guile 2.2. In any case I'm not maintaining that one, I just changed some of the variables because I didn't know about pkgs/top-level/aliases.nix, and furthermore this PR was just supposed to mainly be for adding me as maintainer. I think there's at least another module that could do with an update, but I wanted to do it separately (in case of complications/build failures).

Although I am willing to maintain guile-gnome as well if I wanted, and/or make a PR to update it to 2.16.5.
