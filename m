From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Tue, 02 May 2017 11:57:34 +0000
Message-ID: <25274.c298615004@nixpkgs.nixlore.dev>
In-Reply-To: <25274@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#issuecomment-298615004
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. you're probably right. ``.override`` to configure weechat is enough. maybe having a service that would spawn weechat+tmux like i do [here](https://github.com/garbas/dotfiles/blob/master/nixos/floki.nix#L105)

2. & 3. I would love to poke with weechat's code but this goes beyond my skills.

4. Sorry for the confusion. I was talking about scripts. instead of using weechat to pull in *unknown* code we can use nix. That would of-course require us to disable ``/scripts`` command.
