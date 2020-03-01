From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] go_1_14: init at 1.14 and switch to it (backport)
Date: Sun, 01 Mar 2020 15:35:51 +0000
Message-ID: <81266.c593110533@nixpkgs.nixlore.dev>
In-Reply-To: <81266@nixpkgs.nixlore.dev>
References: <81266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81266#issuecomment-593110533
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm gonna go ahead and try to build all packages and we'll see which ones fail.

That's good, but it is going into staging-20.03 so we could use hydra for this https://hydra.nixos.org/jobset/nixpkgs/staging-20.03. But I guess it's also better for something to be adequately tested before merging in the first place.
