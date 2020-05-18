From: "0paIescent" <0paIescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: expose the neovim-unwrapped manpage
Date: Mon, 18 May 2020 03:22:09 +0000
Message-ID: <87929.c629924425@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929#issuecomment-629924425
X-GitHub-Login: 0paIescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Sounds good to me, I might as well mention I've got another [branch](https://github.com/NixOS/nixpkgs/compare/master...0paIescent:symlinkJoin_neovim?diff=unified) where I replaced `mkDerivation` with `symlinkJoin` if we want to merge that in while we're messing with neovim.
