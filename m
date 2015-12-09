From: "Szczyp" <Szczyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 17:21:30 +0000
Message-ID: <11530.c163330347@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163330347
X-GitHub-Login: Szczyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok when I'm in the source root patches got applied. Now I'm on the install phase. I can't `sudo installPhase`. I tried to sudo initial `nix-shell` but then I'll need `allowUnfree = true;` in root? Is there some better way to do this?
