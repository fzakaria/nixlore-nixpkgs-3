From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buku: 3.7 -> 3.8
Date: Thu, 16 Aug 2018 11:40:26 +0000
Message-ID: <45033.rc210563858@nixpkgs.nixlore.dev>
In-Reply-To: <45033.rc210431424@nixpkgs.nixlore.dev>
References: <45033@nixpkgs.nixlore.dev> <45033.rc210431424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45033#discussion_r210563858
X-GitHub-Login: Mic92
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

There are many counter example also in python packages and also for flask. I am not sure how consistent this was done for all flask packages, but it looks a bit messy, if the directory contains a hyphen as well as the upstream name, but we use sometimes hyphens and sometimes underscores.
