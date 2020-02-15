From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim (and maybe vim): `v:progpath` is set to the unwrapped executable
Date: Sat, 15 Feb 2020 22:41:04 +0000
Message-ID: <78033.c586648045@nixpkgs.nixlore.dev>
In-Reply-To: <78033@nixpkgs.nixlore.dev>
References: <78033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78033#issuecomment-586648045
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the _unwrapped_ program is seen in process listings, whereas to be able to restore programs one would need to restart the _wrapper_ program.

Searching through the process list sounds bad to me in the first place.

> Not sure how to fix that...

Firenvim's fix for this is https://github.com/glacambre/firenvim/commit/6cd421e423d7fc5f7826e08907b27053160d30bb. I personally dislike it but its the only possible solution that I see, for the moment.
