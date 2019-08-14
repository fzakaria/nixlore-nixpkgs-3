From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: create default group if not overridden
Date: Wed, 14 Aug 2019 09:15:09 +0000
Message-ID: <65566.c521168591@nixpkgs.nixlore.dev>
In-Reply-To: <65566@nixpkgs.nixlore.dev>
References: <65566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65566#issuecomment-521168591
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is the following:

I use syncthing to sync a bunch of directories from my home directory (most notably, org-mode files). I need these to be owned by my user.

I think of `user` option in a similar way as of `services.locate.localuser` (which is used to set a user to search local directories as). I understand they are very different from the implementation point of view, but from the usage perspective they are not.
