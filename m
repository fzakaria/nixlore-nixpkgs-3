From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Thu, 10 Nov 2016 09:16:07 +0000
Message-ID: <19785.c259639330@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-259639330
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pschuprikov, @Ralith: Could you try to `ln -s ~/.nix-profile/share/terminfo/ ~/.terminfo` ? I think it should solve your problem. If it indeed does, then maybe there is no need to patch all the shells to support  updates to TERMINFO_DIRS :-).
