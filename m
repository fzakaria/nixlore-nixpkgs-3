From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary crashes on startup
Date: Thu, 09 Jan 2020 23:10:00 +0000
Message-ID: <77397.c572798925@nixpkgs.nixlore.dev>
In-Reply-To: <77397@nixpkgs.nixlore.dev>
References: <77397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77397#issuecomment-572798925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I've checked I can at least start geary with this
```
programs.dconf.enable = true;
services.gnome3.gnome-keyring.enable = true;
services.gnome3.gnome-online-accounts.enable = true;
```
