From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.coc-nvim: 0.0.72 -> 0.0.73 (and change override)
Date: Mon, 15 Jul 2019 09:28:36 +0000
Message-ID: <64749.r261711691@nixpkgs.nixlore.dev>
In-Reply-To: <64749@nixpkgs.nixlore.dev>
References: <64749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64749#pullrequestreview-261711691
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've noticed the runtime going out of sync with the javascript causing problems so I support this.
Now that the script is fully described in overrides.nix, maybe we should remove it from vim-plugin-names ?. 
@timokau

Reviewed-by: teto <teto@users.noreply.github.com>
