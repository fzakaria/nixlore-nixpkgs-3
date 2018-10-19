From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 19 Oct 2018 05:20:52 +0000
Message-ID: <48637.c431247937@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-431247937
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i try to enable both `gnome3` and `elementary` this happens
```
error: The unique option `networking.networkmanager.basePackages.modemmanager' is defined multiple times, in `nixos/modules/services/x11/desktop-managers/elementary.nix' and `nixos/modules/services/x11/desktop-managers/gnome3.nix'.
```
