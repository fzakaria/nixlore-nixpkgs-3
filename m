From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Fri, 01 Nov 2019 10:49:46 +0000
Message-ID: <65362.rc341526838@nixpkgs.nixlore.dev>
In-Reply-To: <65362.rc317178537@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev> <65362.rc317178537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#discussion_r341526838
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libpeas
> +    libxml2
> +  ];
> +
> +  checkInputs = [
> +    dbus
> +    xvfb_run
> +    xlibs.xauth

@lheckemann ^
