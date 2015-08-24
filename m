From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Mon, 24 Aug 2015 12:32:45 +0000
Message-ID: <9073.c134175126@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-134175126
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the simplest case when your dotfiles just symlink to files in your dotfiles git repo (or maybe the are the files in your git repo, like when using `vcsh`)
and all the `configuration.nix` does is lists how to deploy them, you just update them in place in your home dir and the system update does exactly nothing or prints a warning for your user, while updating other users that use same dotfiles.
