From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE: Add KMyMoney
Date: Sat, 28 Apr 2018 11:59:57 +0000
Message-ID: <39647.c385169815@nixpkgs.nixlore.dev>
In-Reply-To: <39647@nixpkgs.nixlore.dev>
References: <39647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39647#issuecomment-385169815
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: Point 2 fixed. As for point 3: To me, `meta.maintainers` means `I will watch this package and continuously make improvements and updates` - after all there is `git shortlog` to see who's made the most changes. So I'd guess we don't have a general consensus on that, right?

Quoting `maintainers` in https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes:

> A list of names and e-mail addresses of the maintainers of this Nix expression. If you would like to be a maintainer of a package, you may want to add yourself to nixpkgs/lib/maintainers.nix and write something like `[ stdenv.lib.maintainers.alice stdenv.lib.maintainers.bob ]`.

To me this sounds like more than just writing the initial expression and maybe fixing build errors.
