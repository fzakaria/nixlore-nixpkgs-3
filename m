From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: 0.620 -> 0.630
Date: Tue, 18 Sep 2018 07:05:53 +0000
Message-ID: <46788.rc218318697@nixpkgs.nixlore.dev>
In-Reply-To: <46788.rc218318072@nixpkgs.nixlore.dev>
References: <46788@nixpkgs.nixlore.dev> <46788.rc218318072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46788#discussion_r218318697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/extensions.nix b/pkgs/development/python-modules/mypy/extensions.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04h8brrbbx151dfa2cvvlnxgmb5wa00mhd2z7nd20s8kyibfkq1p";
> +  };
> +
> +  disabled = !isPy3k;

080b3ef0b59
