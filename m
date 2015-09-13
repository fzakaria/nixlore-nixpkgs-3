From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute / substituteInPlace don't fail on missing files
Date: Sun, 13 Sep 2015 10:54:01 +0000
Message-ID: <9744.c139859842@nixpkgs.nixlore.dev>
In-Reply-To: <9744@nixpkgs.nixlore.dev>
References: <9744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9744#issuecomment-139859842
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: While we're at it, the nix-on-windows report claims that this function is quite slow in bash so perhaps this should be rewritten with gnused?

https://github.com/NixOS/nixpkgs/blob/e4644a5b582703e6fa3b1c2e97a99e3bc3f7ce4c/pkgs/stdenv/generic/setup.sh#L370-L409
