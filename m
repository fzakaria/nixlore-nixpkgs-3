From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Mon, 23 Nov 2015 18:39:37 +0000
Message-ID: <11155.c159023230@nixpkgs.nixlore.dev>
In-Reply-To: <11155@nixpkgs.nixlore.dev>
References: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155#issuecomment-159023230
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean not sure if it links $out/share/zsh/site-functions of derviations on nixos-rebuild? And has an additional path in zshs fpath by default? Or you mean if we want that behaviour? For the former -- in the worst case it does nothing :) For the later -- this is eqivalent to /usr/local/share/zsh/site-functions couldn't be so bad.
