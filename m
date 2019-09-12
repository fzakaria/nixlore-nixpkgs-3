From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman shows a cryptic warning on startup (xfce)
Date: Thu, 12 Sep 2019 15:28:57 +0000
Message-ID: <68591.c530879325@nixpkgs.nixlore.dev>
In-Reply-To: <68591@nixpkgs.nixlore.dev>
References: <68591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68591#issuecomment-530879325
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xfce4-12 or xfce4-14?

Also I don't think you should install blueman with `nix-env`. We have a module
```
services.blueman.enable
```
