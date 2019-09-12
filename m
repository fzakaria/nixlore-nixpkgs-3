From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gtk3.setupHook: clear icon-theme.cache in preFixup
Date: Thu, 12 Sep 2019 15:14:03 +0000
Message-ID: <68552.c530872959@nixpkgs.nixlore.dev>
In-Reply-To: <68552@nixpkgs.nixlore.dev>
References: <68552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68552#issuecomment-530872959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar https://github.com/worldofpeace/nixpkgs/commit/bffc3be10942415be5770805a64d0d09f2a36e05 is to split the icon cache hook out of gtk3 so it can be used in gtk2. (gtk4 at some point as well)
