From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Wed, 07 Oct 2020 04:26:37 +0000
Message-ID: <85040.rc500730015@nixpkgs.nixlore.dev>
In-Reply-To: <85040.patch.905cf1555c59@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev> <85040.patch.905cf1555c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#discussion_r500730015
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prevo/tools.nix b/pkgs/applications/misc/prevo/tools.nix
> @@ -0,0 +1,38 @@
> [...]
> +      of the Esperanto dictionary Reta Vortaro.
> +
> +      This package provides the command line application prevo to query a local
> +      ReVo database, as well as the command line tool revodb to create such a
> +      database for this application or for the Android app of the same name.
> +    '';
> +    homepage = "https://github.com/bpeel/prevodb";
> +    license = licenses.gpl2;

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
