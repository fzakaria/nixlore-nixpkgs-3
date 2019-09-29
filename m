From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: disable libinput from being enabled by default
Date: Sun, 29 Sep 2019 21:11:11 +0000
Message-ID: <70031.c536341528@nixpkgs.nixlore.dev>
In-Reply-To: <70031@nixpkgs.nixlore.dev>
References: <70031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70031#issuecomment-536341528
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do have the option @kcalvinalvin, you can change the value of the option (it uses mkDefault).
```
services.xserver.libinput.enable = false;
```
