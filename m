From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Tue, 30 Jan 2018 18:37:15 +0000
Message-ID: <34416.rc164837977@nixpkgs.nixlore.dev>
In-Reply-To: <34416.rc164726155@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.rc164726155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r164837977
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marisa-python/default.nix b/pkgs/development/python-modules/marisa-python/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0z4bf55np08q3cbi6gvj3cpw3zp8kf2d0jq6k74pjk066m7rapbb";
> +  };
> +
> +  nativeBuildInputs = [ swig marisa ];
> +  buildinputs = [ marisa ];
> +
> +  preBuild = ''
> +    cd bindings/python

fixed
