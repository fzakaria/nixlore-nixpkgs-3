From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Sun, 11 Aug 2019 18:14:13 +0000
Message-ID: <66249.c520248875@nixpkgs.nixlore.dev>
In-Reply-To: <66249@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#issuecomment-520248875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I've forgotten that obviously you don't need to patch binaries like this for darwin, and I miss suggested `gpm` when I meant `gmp` which is what haskell use's for multiple precision arithmetic.
