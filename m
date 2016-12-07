From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim does not work on macOS 10.12 Sierra
Date: Wed, 07 Dec 2016 19:19:28 +0000
Message-ID: <18466.c265544728@nixpkgs.nixlore.dev>
In-Reply-To: <18466@nixpkgs.nixlore.dev>
References: <18466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18466#issuecomment-265544728
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind; noobie mistakes on my end. The first time I tried it, I hadn't updated my nix-channel to pull the latest.  Then I added the overrides above and updated my nix-channel, at which point I think I was mistakenly pinning to an old version (probably due to a misunderstanding of how to write Nix expressions).

Now I've updated the channel, removed all of my override code, done a fresh neovim install, and everything just works.  Thanks for fixing this a few weeks ago 👍
