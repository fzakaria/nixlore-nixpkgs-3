From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 23:13:19 +0000
Message-ID: <6879.c83220706@nixpkgs.nixlore.dev>
In-Reply-To: <6879@nixpkgs.nixlore.dev>
References: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879#issuecomment-83220706
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize this was a NixOS machine. I foolishly assumed it wasn't because I'd encountered the same problem with non-nixos installs. Are you using `program.zsh.enable = true` in your configuration.nix?  If yes, this could be a bug in that NixOS module. If no, try it out and you might no longer need ~/.zshenv
