From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgresql-libpq fails to link on Darwin
Date: Wed, 28 Nov 2018 01:45:59 +0000
Message-ID: <50902.c442286929@nixpkgs.nixlore.dev>
In-Reply-To: <50902@nixpkgs.nixlore.dev>
References: <50902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-442286929
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @LnL7 , I'll make a PR to use `${stdenv.hostPlatform.extensions.sharedLibrary}` instead of `.so` in that script.
