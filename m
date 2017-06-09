From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man path not reliable
Date: Fri, 09 Jun 2017 08:33:26 +0000
Message-ID: <22318.c307329819@nixpkgs.nixlore.dev>
In-Reply-To: <22318@nixpkgs.nixlore.dev>
References: <22318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22318#issuecomment-307329819
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having trouble showing man pages at the moment.
Edit: I got `man nix-env` working by reinstalling nix via: `nix-env -iA nixpkgs.nixStable` and setting `export MANPATH=~/.nix-profile/share/man:$MANPATH`
