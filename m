From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: init -> 0.5.0
Date: Mon, 25 Jun 2018 13:04:26 +0000
Message-ID: <42535.rc197787459@nixpkgs.nixlore.dev>
In-Reply-To: <42535.patch.6056c0672180@nixpkgs.nixlore.dev>
References: <42535@nixpkgs.nixlore.dev> <42535.patch.6056c0672180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42535#discussion_r197787459
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = http://arminstraub.com/software/krop;
> +    description = "Graphical tool to crop the pages of PDF files";
> +    longDescription = ''
> +

Nitpick: Maybe remove that empty line?
