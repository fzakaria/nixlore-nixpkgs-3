From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs fails to build
Date: Fri, 22 Jun 2018 09:13:57 +0000
Message-ID: <34783.c399377756@nixpkgs.nixlore.dev>
In-Reply-To: <34783@nixpkgs.nixlore.dev>
References: <34783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34783#issuecomment-399377756
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crisoagf I don't fully understand it, but I believe this is just because `semigroups` got merged into `base` starting with GHC 8, and maybe `ghcjs` used to be `7.10.*` still. (That this situation would cause a problem still shows that something is wrong, but it's not so clear what.) Either way, there is now `ghcjs-8.2.0.1` in `nixos-unstable`, so I think this can be closed.
