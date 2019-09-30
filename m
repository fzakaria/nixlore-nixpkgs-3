From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] autoPatchelfHook: search a valid interpreter, or fail
Date: Mon, 30 Sep 2019 01:40:59 +0000
Message-ID: <66620.r294718277@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620#pullrequestreview-294718277
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the pull request :-)

However, besides the comments mentioned, I'm against introducing unnecessary complexity if there is not a really compelling reason to do so. For the Spacechem example you mentioned, can't you just use `callPackage_i686` like [this](https://github.com/openlab-aux/vuizvui/blob/602cb4f6812bd0612fa8a50e4b6ed2265f8b4142/pkgs/games/humblebundle/default.nix#L26), because it seems that the game is 32bit only?
