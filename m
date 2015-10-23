From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install worked rails for nixos with ruby-1.9 from nixpkgs
Date: Fri, 23 Oct 2015 16:56:41 +0000
Message-ID: <120.c150632351@nixpkgs.nixlore.dev>
In-Reply-To: <120@nixpkgs.nixlore.dev>
References: <120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120#issuecomment-150632351
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@perestoronin thank you. It work for me, but also requires `which` and `pkgconfig` packages for Nix system and `libyaml` & `ncurses` for `rvm pkg`. And I didn't add `openssl`, `readline` and `zlib` to Nix packages.
_UPD:_ but still not able to install gem `nokogiri`...
