From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Thu, 20 Sep 2018 08:42:30 +0000
Message-ID: <46724.c423096161@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#issuecomment-423096161
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can do something here https://github.com/NixOS/nixpkgs/blob/139924308181c0ad1b7b27d1e22e15e25b04f7ba/nixos/modules/services/misc/emby.nix#L38
that if this directory exists we ensure everything in it has the correct permissions.
Though I wonder why it isn't so in the first place.
