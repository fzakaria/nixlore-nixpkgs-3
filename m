From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watson: 1.5.2 -> 1.7.0
Date: Mon, 01 Jul 2019 02:27:59 +0000
Message-ID: <63972.c507094156@nixpkgs.nixlore.dev>
In-Reply-To: <63972@nixpkgs.nixlore.dev>
References: <63972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63972#issuecomment-507094156
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you mentioned with `nix-review` is because a dependency `pytest-mock` tests are failing on master.

~~I probably should be able to fix this shortly :+1:~~

See #63826 and #149
