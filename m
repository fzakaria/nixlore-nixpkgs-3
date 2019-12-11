From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Wed, 11 Dec 2019 03:22:03 +0000
Message-ID: <74966.c564362287@nixpkgs.nixlore.dev>
In-Reply-To: <74966@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#issuecomment-564362287
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested like
```
XDG_DATA_DIRS="$XDG_DATA_DIRS:$(nix-build -A sweet)/share" "$(nix-build -A gtk3.dev)/bin/gtk3-widget-factory"
```

and `Ctrl+Shift+d` -> Debugger Window -> Visual -> GTK Theme
