From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedesktop modules: disable by default
Date: Wed, 26 Sep 2018 12:37:45 +0000
Message-ID: <45920.c424699274@nixpkgs.nixlore.dev>
In-Reply-To: <45920@nixpkgs.nixlore.dev>
References: <45920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45920#issuecomment-424699274
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a supporter of the XDG spec that - has now outlived the X ecosystem since non X programs support it: ncmpcpp/neovim/khal/khard/... so I am kind of wary as to anything that makes it harder to use.
While disabling icons/menus might be straigthforward, I would keep mime as is. 
I don't think autostart is abused on servers (systemd being better) so that should be safe to turn off too.

Also I had missed the part `This should only affect headless systems, since they're set in xserver.nix` which is nice (got baited by the title).
