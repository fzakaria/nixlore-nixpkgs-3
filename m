From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos does not ensure bashInteractive is installed when the default shell isn't bash
Date: Mon, 08 Jun 2015 11:18:16 +0000
Message-ID: <4260.c109955172@nixpkgs.nixlore.dev>
In-Reply-To: <4260@nixpkgs.nixlore.dev>
References: <4260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4260#issuecomment-109955172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't look into the detail, but `nix-shell --command $SHELL` work pretty good,
for both bash and zsh.
