From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Tue, 10 Dec 2019 16:36:41 +0000
Message-ID: <71300.c564119088@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-564119088
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could also see if there is any difference between alacritty and the ncurses version of the termfile: https://raw.githubusercontent.com/mirror/ncurses/master/misc/terminfo.src
Than we could add the patch for ncurses if it turns out to be broken.
