From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bamf: generate bamf-2.index
Date: Mon, 11 Feb 2019 01:20:45 +0000
Message-ID: <55470.c462200132@nixpkgs.nixlore.dev>
In-Reply-To: <55470@nixpkgs.nixlore.dev>
References: <55470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470#issuecomment-462200132
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh never mind, this should be fine since this fragment will be inherited into the user environment 
https://github.com/NixOS/nixpkgs/blob/8a8056c302bf395f70fa72ac52984e4b3698bb9a/nixos/modules/config/system-path.nix#L144
https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/nixos/modules/config/users-groups.nix#L563
