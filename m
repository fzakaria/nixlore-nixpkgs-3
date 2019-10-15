From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.synaptics.enable=true causes exception while upgrading to 19.9
Date: Tue, 15 Oct 2019 20:36:08 +0000
Message-ID: <71194.c542393363@nixpkgs.nixlore.dev>
In-Reply-To: <71194@nixpkgs.nixlore.dev>
References: <71194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71194#issuecomment-542393363
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means a module automatically enables it @p-alik.

Could you try?
```
services.xserver.libinput.enable = false;
services.xserver.synaptics.enable = true;
```
