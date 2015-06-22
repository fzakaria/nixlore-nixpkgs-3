From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Mon, 22 Jun 2015 08:00:46 +0000
Message-ID: <8423.c114034353@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114034353
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal opinion would be, to not build from source if that's an
option(Use prebuilt binaries). While we have tools like npm2nix and
bower2nix, I guess in cases like popcorntime, it only makes maintainance of
the package harder, for no real extra benefit.

V pon., 22. jun. 2015 7:41 dop. je oseba Bjørn Forsman <
notifications@github.com> napisala:

> nix says the the hash for "backbone" is wrong (the one in
> .../popcorntime/bower.nix).
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114011147.
