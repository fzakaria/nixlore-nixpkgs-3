From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 22 Nov 2019 15:46:43 +0000
Message-ID: <26754.c557583882@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-557583882
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I was thinking of having a `systemd.user.services.install-vimrc = {...}` service that copied or rsync'ed a .vimrc into $HOME. These days I configure vim in Nix like this: https://github.com/bjornfor/nixos-config/tree/2116bdbdf16b2687d29e7b31f298adfa87b04f9a/pkgs/vim.

Note that since I wrote that comment, there is the [home-manager](https://github.com/rycee/home-manager) which allows configuring vim (among other things) in Nix, per user.
