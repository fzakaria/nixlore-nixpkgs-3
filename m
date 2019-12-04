From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Wed, 04 Dec 2019 01:28:37 +0000
Message-ID: <74242.c561433507@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#issuecomment-561433507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you mind cleaning up the commit history? there should rougly be a commit per package change, so multiple fixes should be squashed
> 
> `git rebase -i` will be your very dear friend

I haven't suggested a particular commit history because it's very wip.
I'm fine with at least the commits coming in a way where it's changes per package so I can review them properly. In the end, `cinnamon: init at some_version` is fine with me very new package sets.
Though I'm not opposed to it being a commit per package :smile: But at that point I'd reset and recreate the `callPackage` file from scratch.
