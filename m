From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Thu, 03 Oct 2019 01:01:18 +0000
Message-ID: <70276.c537742199@nixpkgs.nixlore.dev>
In-Reply-To: <70276@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#issuecomment-537742199
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to accept this with the dconf specific generation code in this module.

It would need to be abstracted to https://github.com/NixOS/nixpkgs/issues/54150.
