From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Tue, 15 Jun 2021 01:00:04 +0000
Message-ID: <84989.rc651372734@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r651372734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -2,7 +2,16 @@
> [...]
> +, pytz
> +, python-dateutil
> +, python-gnupg
> +, feedparser
> +, sqlalchemy
> +, pysocks
> +, mock
> +, cryptography

```suggestion
, cryptography
, stdenv
```
