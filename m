From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't move windows using KDE with nvidiaLegacy390 on 19.03
Date: Sat, 13 Apr 2019 18:26:18 +0000
Message-ID: <59403.c482858857@nixpkgs.nixlore.dev>
In-Reply-To: <59403@nixpkgs.nixlore.dev>
References: <59403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59403#issuecomment-482858857
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I removed all NVIDIA-specific configuration from my `configuration.nix` and I'm still experiencing the same issue with resizing, could it be something else?

I don't know what it is with plasma and nixos sometimes, but maybe try moving out like all of your dotfiles?
(.cache .local etc.)
