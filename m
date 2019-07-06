From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keybase{,-gui}: 3.0.0 -> 4.1.0
Date: Sat, 06 Jul 2019 21:04:19 +0000
Message-ID: <64375.c508953513@nixpkgs.nixlore.dev>
In-Reply-To: <64375@nixpkgs.nixlore.dev>
References: <64375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64375#issuecomment-508953513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I apologize, wasn't aware of this package.
> 
> Future facing, #64377 imports the keybase package as part of kbfs, which should fix the issue of nix-review not picking it up. Thank you @worldofpeace for your attention to detail :)

You're welcome. And I think because `kbfs` uses `keybase` `src` it should cause a rebuild so maybe `nix-review` will pick it up.
