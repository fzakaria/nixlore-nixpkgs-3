From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: use wrapQtAppsHook
Date: Wed, 07 Aug 2019 00:03:44 +0000
Message-ID: <66222.c518887437@nixpkgs.nixlore.dev>
In-Reply-To: <66222@nixpkgs.nixlore.dev>
References: <66222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66222#issuecomment-518887437
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angristan  How about `rdesktop-vrdp`? It's conditioned with `!headless` so I don't know if it uses qt.
