From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mariadb failing on darwin
Date: Thu, 11 Jun 2015 19:41:05 +0000
Message-ID: <8155.c111256055@nixpkgs.nixlore.dev>
In-Reply-To: <8155@nixpkgs.nixlore.dev>
References: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155#issuecomment-111256055
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and ncurses doesn't build a shared lib on darwin: https://github.com/NixOS/nixpkgs/blob/03e4e3e92a25386ed559e3c4a70782c7f07fa355/pkgs/development/libraries/ncurses/default.nix#L25
