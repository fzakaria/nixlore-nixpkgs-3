From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Tue, 11 Feb 2014 04:57:59 +0000
Message-ID: <1375.c34726587@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34726587
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point; it does seem to work well in existing cases.  Now I am not so attached to separate files.

I put all the coins in one file and removed all the individual coins except bitcoin from all-packages.nix.  I also renamed the directory to bitcoin_etc.  Maybe a better name is possible.
