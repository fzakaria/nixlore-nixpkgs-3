From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: move ./pkgs/misc/vim-plugins/update.py to maintainers/scripts/ ?
Date: Tue, 04 Jun 2019 16:31:09 +0000
Message-ID: <62062.c498746501@nixpkgs.nixlore.dev>
In-Reply-To: <62062@nixpkgs.nixlore.dev>
References: <62062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62062#issuecomment-498746501
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It means that removing pkgs/misc/vim-plugins/generated.nix shouldn't prevent nixpkgs evaluation (like for haskell or lua generated file). It makes some tasks faster (when the file generated is not valid nix or when rebasing for instance)
