From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dictances: init at 1.5.0
Date: Sat, 09 Nov 2019 15:35:33 +0000
Message-ID: <73079.rc344449157@nixpkgs.nixlore.dev>
In-Reply-To: <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
References: <73079@nixpkgs.nixlore.dev> <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73079#discussion_r344449157
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictances/default.nix b/pkgs/development/python-modules/dictances/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  # Missing some nixpkgs
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Distances and divergences between distributions implemented in python";
> +    homepage = "https://github.com/LucaCappelletti94/distances";

Is the canonical homepage `dictances` or `distances`? `distances` seems to redirect to `dictances` so that might suggest this is wrong.
