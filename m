From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Sun, 05 Jun 2016 18:10:15 +0000
Message-ID: <1750.c223827917@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-223827917
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm I don't quite follow how your setup works for dotfiles. For example, does your .bashrc file end up in your home directory? It seems to be installed in `$out/userHome`, which presumably is a path in `/nix/store` - so how does bash know to look there for its config file?
