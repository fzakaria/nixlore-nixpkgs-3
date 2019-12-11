From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Wed, 11 Dec 2019 03:15:59 +0000
Message-ID: <74966.c564361087@nixpkgs.nixlore.dev>
In-Reply-To: <74966@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#issuecomment-564361087
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace are you familiar with themes?

Absolutely familiar :+1: .

You can test this by installing it into your nix-profile, themes are loaded from XDG_DATA_DIRS.
If someone prefers to not modify their system state they could do
```
GTK_THEME=$theme_name XDG_DATA_DIRS="$XDG_DATA_DIRS:$nix_store_path_to_theme/share" $some_gtk_program
```
