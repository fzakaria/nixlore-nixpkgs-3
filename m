From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Sat, 24 Aug 2019 21:41:11 +0000
Message-ID: <64560.c524582811@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-524582811
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto not everything works. i think last thing i was trying to get coc-python to work but lost the battle with time :) but coc-rls worked like magic for rust :smile: 

Also I have no idea how to upstream this, since some coc extensions also require some settings to be set correctly (https://github.com/garbas/nvim-config/blob/31a2e3b0482b0ab4048d96006e8a3576e949ca54/default.nix#L49)
