From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sun, 21 Mar 2021 03:05:07 +0000
Message-ID: <87928.rc598212299@nixpkgs.nixlore.dev>
In-Reply-To: <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r598212299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/gemset.nix b/pkgs/development/web/htmlbeautifier/gemset.nix
> @@ -0,0 +1,12 @@
> [...]
> +    source = {
> +      remotes = ["https://rubygems.org"];
> +      sha256 = "17015f37xrrkzvw1mdvxlyk6iam5p8h5d4my39rd96lnc1mvkw8s";
> +      type = "gem";
> +    };
> +    version = "1.3.1";
> +  };
> +}

Missing final new line.
