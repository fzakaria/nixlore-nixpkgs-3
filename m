From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallery-dl: init at 1.8.2
Date: Tue, 07 May 2019 17:45:35 +0000
Message-ID: <60322.rc281748690@nixpkgs.nixlore.dev>
In-Reply-To: <60322.rc281533934@nixpkgs.nixlore.dev>
References: <60322@nixpkgs.nixlore.dev> <60322.rc281533934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60322#discussion_r281748690
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +  propagatedBuildInputs = with python3Packages; [ requests ];
> +
> +  meta = {
> +    description = "Command-line program to download image-galleries and -collections from several image hosting sites";
> +    homepage = https://github.com/mikf/gallery-dl;

Ah well, I guess it's not finalized yet and we can change it later. gonna merge it now
