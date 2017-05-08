From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 17:44:29 +0000
Message-ID: <25583.rc115308718@nixpkgs.nixlore.dev>
In-Reply-To: <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115308718
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p 'python3.withPackages(ps: with ps; [ requests toolz unidecode ])'

`unidecode` do not seem to be used.
