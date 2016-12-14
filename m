From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: can not pair with steam controller
Date: Wed, 14 Dec 2016 23:29:55 +0000
Message-ID: <21159.c267189839@nixpkgs.nixlore.dev>
In-Reply-To: <21159@nixpkgs.nixlore.dev>
References: <21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21159#issuecomment-267189839
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange because SDL2 should be in Steam Runtime. Try adding `SDL2` to `multiPkgs` list in `pkgs/games/steam/chrootenv.nix`; does it help?
