From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 23:21:31 +0000
Message-ID: <75164.c639890513@nixpkgs.nixlore.dev>
In-Reply-To: <75164@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#issuecomment-639890513
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I said in my email, I don't really understand why this is necessary (what are the advantages over your own shell.nix or just adding these packages to your system?).

This is the question why I requested external review. I believe its is worthwhile because neovim is popular enough that people may want to contribute. The dependencies to hack on neovim are neither obvious or well documented so instead of having everyone tweaking his own shell.nix, I thought I could share the changes. It's only because of this specificity that I believe it's worthwhile to have in nixpkgs. Also the complexity is low. But yeah it still is more complex than the current one so I could understand not wanting that in. I do help maintaining (the) neovim (package) if that can help with my case :)
