From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Wed, 05 Feb 2014 13:27:16 +0000
Message-ID: <1682.c34166386@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-34166386
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`theme` passed into nixos module can be just passed forward to the package, since now code inside the package will handle it.

That meas you can remove `slimThemesDir` and get `SLIM_THEMESDIR` from package attributes
