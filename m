From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: NixOS module is broken because of /share/fish/vendor_completions.d
Date: Sun, 03 Jul 2016 19:42:04 +0000
Message-ID: <16614.c230171362@nixpkgs.nixlore.dev>
In-Reply-To: <16614@nixpkgs.nixlore.dev>
References: <16614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16614#issuecomment-230171362
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do that yesterday but failed. I'll be busy during the week but will try again next weekend. 

FWIW, my full config is available at [github](https://github.com/rasendubi/dotfiles/blob/master/nixos/configuration.nix) -- adding `programs.enable.fish = true;` breaks it for me.
