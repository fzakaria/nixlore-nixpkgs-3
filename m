From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Wed, 10 Jul 2019 02:21:10 +0000
Message-ID: <64426.c509880920@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509880920
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok let's merge this because I know it can be a pain to rebase the vim generated plugins.
I hope there will be some follow up PRs to make the different plugins work out of the box as much as possible.

@malob you can just look at pkgs/misc/vim-plugins/overrides.nix and try to adapt these to the different plugins.
