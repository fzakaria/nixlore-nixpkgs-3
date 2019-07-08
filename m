From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Mon, 08 Jul 2019 08:30:52 +0000
Message-ID: <64426.c509131444@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509131444
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the PR in several commits for easier review.
All I did initially was follow the default steps of adding vim plugins: https://github.com/NixOS/nixpkgs/blob/5ded60dfc4178045ac6b11c3a49c404c0376449a/pkgs/misc/vim-plugins/default.nix#L13-L15

Some of these will require extra steps indeed, however I think it's nice to at least have the extensions in `nixpkgs` already as a first step. (similarly how it was done for `coc-nvim` itself)
