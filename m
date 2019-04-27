From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallery-dl: init at 1.8.2
Date: Sat, 27 Apr 2019 23:41:01 +0000
Message-ID: <60322.rc279171843@nixpkgs.nixlore.dev>
In-Reply-To: <60322.patch.f8628b920229@nixpkgs.nixlore.dev>
References: <60322@nixpkgs.nixlore.dev> <60322.patch.f8628b920229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60322#discussion_r279171843
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  doCheck = false;
> +  propagatedBuildInputs = with python3Packages; [ requests ];
> +
> +    meta = {
> +    description = "Command-line program to download image-galleries and -collections from several image hosting sites";
> +    homepage = https://github.com/mikf/gallery-dl;
> +    license = lib.licenses.gpl3;

The code indicated GPLv2.
