From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 09:28:18 +0000
Message-ID: <67466.c524790639@nixpkgs.nixlore.dev>
In-Reply-To: <67466@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#issuecomment-524790639
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Otherwise, I would say add release notes and it will be ready for merge.

I think it would be convenient for me to do this once I harmonize the defaults immediately following this.
Currently `core-utilities` is just the optional packages from before, and needs to split into the actual core and something like `extra-packages`.
