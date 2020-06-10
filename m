From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages: haddock should use NIX_GHC_LIBDIR by default
Date: Wed, 10 Jun 2020 05:58:01 +0000
Message-ID: <40377.c641741728@nixpkgs.nixlore.dev>
In-Reply-To: <40377@nixpkgs.nixlore.dev>
References: <40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40377#issuecomment-641741728
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell '<nixpkgs>' -A haskellPackages.parsec.env`

I wouldn't start a shell this way anymore. Hm.

Can't reproduce while using `ghcWithPackages`, which is how I would do things nowadays.

Closing.
