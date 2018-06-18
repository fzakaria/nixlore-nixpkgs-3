From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus segfaults with deja-dup installed
Date: Mon, 18 Jun 2018 20:37:44 +0000
Message-ID: <42176.c398187475@nixpkgs.nixlore.dev>
In-Reply-To: <42176@nixpkgs.nixlore.dev>
References: <42176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42176#issuecomment-398187475
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably misunderstand the issue, can't this be resolved similarly to `giDiscoverSelf`?

https://github.com/NixOS/nixpkgs/blob/804285f589ded484b530750dd1ec03b9052bcdac/pkgs/development/libraries/gobject-introspection/setup-hook.sh#L15-L19
