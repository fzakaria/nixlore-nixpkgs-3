From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove ~/bin from NixOS path
Date: Mon, 07 May 2018 21:13:26 +0000
Message-ID: <40065.c387208420@nixpkgs.nixlore.dev>
In-Reply-To: <40065@nixpkgs.nixlore.dev>
References: <40065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40065#issuecomment-387208420
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do need ~/bin in PATH but add it in ~/.bashrc (from a shared dotfiles git repo) anyway,  so on my NixOS systems it currently ends up in PATH twice :smile: . No objections to removing it from shells-environment.nix
