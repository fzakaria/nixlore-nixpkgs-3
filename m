From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: wrap at-spi-bus-launcher
Date: Fri, 23 Aug 2019 03:08:29 +0000
Message-ID: <67320.c524155278@nixpkgs.nixlore.dev>
In-Reply-To: <67320@nixpkgs.nixlore.dev>
References: <67320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67320#issuecomment-524155278
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a comment why we aren't using `wrapGAppsHook`?

And do you still think we should have 
```
gnome3.dconf.lib gtk3
```

as deps for `wrapGAppsHook`?
(perhaps we need a bootstrap version)
