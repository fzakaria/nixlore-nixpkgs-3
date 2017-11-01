From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kisslicer: init at 1.6.2
Date: Wed, 01 Nov 2017 21:54:51 +0000
Message-ID: <30595.rc148395560@nixpkgs.nixlore.dev>
In-Reply-To: <30595.patch.1c92e3997276@nixpkgs.nixlore.dev>
References: <30595@nixpkgs.nixlore.dev> <30595.patch.1c92e3997276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30595#discussion_r148395560
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kisslicer/default.nix b/pkgs/tools/misc/kisslicer/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    unzip -d kisslicer $src
> +  '';
> +
> +  buildInputs = [
> +    makeWrapper
> +    unzip
> +  ];
> +  installPhase = ''

The convention is to have empty lines between the attributes.
