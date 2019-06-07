From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.semshi: init at 2018-12-05
Date: Fri, 07 Jun 2019 03:07:38 +0000
Message-ID: <62787.c499741707@nixpkgs.nixlore.dev>
In-Reply-To: <62787@nixpkgs.nixlore.dev>
References: <62787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62787#issuecomment-499741707
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the contribution. does it works out of the box ? or must I setup some commands ?
I wonder about the `dependencies = [ python3.pkgs.pynvim ];` efficiency since neovim must have been configured with python3 setup beforehand. I believe we reah the limit of the vim plugin system in nix.
