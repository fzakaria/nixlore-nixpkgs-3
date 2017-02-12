From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.argparse was blocking 16.09 channel update
Date: Sun, 12 Feb 2017 09:03:57 +0000
Message-ID: <22697.c279205544@nixpkgs.nixlore.dev>
In-Reply-To: <22697@nixpkgs.nixlore.dev>
References: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697#issuecomment-279205544
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be related to the grsecurity update?

http://hydra.nixos.org/api/scmdiff?rev1=d2cd8a07cfbd6e7c57a226c0798cde71304a1095&type=git&branch=&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=4f876a4a47fa15692659a6a0ca4044f91449d3eb

That would be fc6a87e1fc80dfc680470da59cde0d1316de7d0b and 98f8cfbb7e429636e93065d95e38a4b2130a4cf7

cc @joachifm @globin
