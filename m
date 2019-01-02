From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chevron: init at 0.13.1
Date: Wed, 02 Jan 2019 07:18:59 +0000
Message-ID: <53094.rc244671814@nixpkgs.nixlore.dev>
In-Reply-To: <53094.patch.91eb803dd9f9@nixpkgs.nixlore.dev>
References: <53094@nixpkgs.nixlore.dev> <53094.patch.91eb803dd9f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53094#discussion_r244671814
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Mustache templating language renderer";
> +    homepage = https://github.com/noahmorrison/chevron;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jnsaff ];
> +  };
> +}

Needs the final newline
