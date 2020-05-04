From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates]: Fix ghcide
Date: Mon, 04 May 2020 15:22:15 +0000
Message-ID: <86765.c623529189@nixpkgs.nixlore.dev>
In-Reply-To: <86765@nixpkgs.nixlore.dev>
References: <86765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86765#issuecomment-623529189
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralon This looks good to me.  Make sure to try this out again tomorrow after the Haskell packages get updated.  If it doesn't compile for some reason, feel free to send another PR.

-----------------------

Just a heads up to @peti that `haskell-updates` won't eval until hackage packages are updated tomorrow.  If there are any problems with eval after that, feel free to revert this commit and ping @maralorn.
