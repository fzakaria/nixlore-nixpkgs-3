From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Mon, 25 Feb 2019 05:54:37 +0000
Message-ID: <56328.rc259684073@nixpkgs.nixlore.dev>
In-Reply-To: <56328.patch.6ebd6ad7aa13@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.patch.6ebd6ad7aa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r259684073
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2851,6 +2851,11 @@
>      github = "matthiasbeyer";
>      name = "Matthias Beyer";
>    };
> +  matti-kariluoma = {

Please split this into a separate commit.
