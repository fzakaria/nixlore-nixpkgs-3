From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 11:33:05 +0000
Message-ID: <34809.r95619876@nixpkgs.nixlore.dev>
In-Reply-To: <34809@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#pullrequestreview-95619876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Please check the contributing guidelines
  - https://nixos.org/nixpkgs/manual/#chap-submitting-changes
  - https://nixos.org/nixpkgs/manual/#contributing
- Commit per logical change, so per expression/package
- We are moving expressions out of `python-packages.nix`

> This changed the package name (in the python ecosystem) from msgpack-python to msgpack,
so provide msgpack-transitional which provides the python package msgpack under its
deprecated name msgpack-python and change referrers to depend on that instead.

The PyPI name is changed, but the module name seems to be the same. No need to provide both then.
