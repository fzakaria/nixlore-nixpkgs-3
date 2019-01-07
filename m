From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 22:26:43 +0000
Message-ID: <53599.rc245819894@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.1b221099042d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.1b221099042d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245819894
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastel/default.nix b/pkgs/development/python-modules/pastel/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = !isPy3k;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/sdispater/pastel;

I'm seeing a license https://github.com/sdispater/pastel/blob/fcfe8fdd42edb4d3d5e701fb3614d9ae9e534f06/setup.py#L25
