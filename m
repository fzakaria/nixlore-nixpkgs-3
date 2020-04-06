From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Vim node packages
Date: Mon, 06 Apr 2020 23:34:28 +0000
Message-ID: <84225.c610090191@nixpkgs.nixlore.dev>
In-Reply-To: <84225@nixpkgs.nixlore.dev>
References: <84225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84225#issuecomment-610090191
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> really wish we had a good node vendoring solution, I'm not a big fan of the large deps.nix:
> 
> ```
>  11,712 pkgs/misc/vim-plugins/node-packages.nix 
> ```

Nobody is, but his is what node is all about :)

This PR only moved vim specific packages from common place to vim in order to make it easier to update.

I should also have said I'm using this for the last 10 days and everything related to coc looks to be working.

@jonringer do you have any other objections? ok to include few changes in one PR?
