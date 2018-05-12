From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 04:26:51 +0000
Message-ID: <40391.rc187763935@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187763935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14291,6 +14310,24 @@ in {
> [...]
> +    pname = "smmap2";
> +    version = "2.0.3";
> +    src = self.fetchPypi {
> +      inherit pname version;
> +      sha256 = "1hvn28p3zvxa98sbi9lrqvv2ps4q284j4jq9a619zw0m7yv0sly7";
> +    };
> +
> +    buildInputs = with self; [ nosexcover ];

`checkInputs`
