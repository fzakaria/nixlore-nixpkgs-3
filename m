From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcos-xfce-edition: init at 8d90e10
Date: Mon, 25 Mar 2019 21:50:55 +0000
Message-ID: <57917.rc268867148@nixpkgs.nixlore.dev>
In-Reply-To: <57917.patch.b50021f540ef@nixpkgs.nixlore.dev>
References: <57917@nixpkgs.nixlore.dev> <57917.patch.b50021f540ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57917#discussion_r268867148
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/mcos-xfce-edition/default.nix b/pkgs/data/themes/mcos-xfce-edition/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "paullinuxthemer";
> +    repo = "McOS-XFCE-Edition";
> +    rev = "8d90e108377e89359e69d83c83099195b6c98f10";
> +    sha256 = "0vvag2gakcsd60ypgkz86s7alhddwk2axgq85v7n4hrda21nhswy";
> +  };
> +
> +#  hash is 0vvag2gakcsd60ypgkz86s7alhddwk2axgq85v7n4hrda21nhswy

Why to keep these commented lines?
