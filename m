From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Thu, 11 Apr 2019 18:10:01 +0000
Message-ID: <51285.rc274566677@nixpkgs.nixlore.dev>
In-Reply-To: <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev> <51285.patch.0e2d27f5af56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#discussion_r274566677
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fped/default.nix b/pkgs/applications/science/electronics/fped/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "An editor that allows the interactive creation of footprints electronic components";
> +    homepage = http://projects.qi-hardware.com/index.php/p/fped/;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ expipiplus1 ];
> +    platforms = with platforms; all;

I'm thinking it's more likely to be `platforms.linux`.
