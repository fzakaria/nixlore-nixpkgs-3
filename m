From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: 0.3.2-pre-2016-01-21 -> 0.6.0
Date: Tue, 12 Dec 2017 13:10:32 +0000
Message-ID: <32591.rc156360585@nixpkgs.nixlore.dev>
In-Reply-To: <32591.rc156353757@nixpkgs.nixlore.dev>
References: <32591@nixpkgs.nixlore.dev> <32591.rc156353757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32591#discussion_r156360585
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, dateutil
> +, umalqurra
> +, pytz
> +, tzlocal
> +, regex
> +, ruamel_yaml }:
> +buildPythonPackage rec {
> +  name = "dateparser-${version}";

ah, that works now! I remember that name was always necessary.
