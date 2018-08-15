From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buku: 3.7 -> 3.8
Date: Wed, 15 Aug 2018 22:38:25 +0000
Message-ID: <45033.rc210431424@nixpkgs.nixlore.dev>
In-Reply-To: <45033.patch.dce1332c5a8d@nixpkgs.nixlore.dev>
References: <45033@nixpkgs.nixlore.dev> <45033.patch.dce1332c5a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45033#discussion_r210431424
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -1,35 +1,38 @@
> [...]
>      beautifulsoup4
>      requests
>      urllib3
> +    flask
> +    flask_api
> +    flask_bootstrap
> +    flask_paginate
> +    flask_wtf

@Mic92 Also look at these deps here, would be weird for some of them to have a "-"
