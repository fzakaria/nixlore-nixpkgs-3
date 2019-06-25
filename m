From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distgen: init at 1.3
Date: Tue, 25 Jun 2019 15:05:52 +0000
Message-ID: <63636.rc297238676@nixpkgs.nixlore.dev>
In-Reply-To: <63636.patch.195e30b74a20@nixpkgs.nixlore.dev>
References: <63636@nixpkgs.nixlore.dev> <63636.patch.195e30b74a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63636#discussion_r297238676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/distgen/default.nix b/pkgs/development/tools/distgen/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    jinja2
> +    six
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +    description = "Templating system/generator for distributions";
> +    license = licenses.gpl2Plus;

Homepage https://github.com/devexp-db/distgen ?
