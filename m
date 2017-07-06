From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 06 Jul 2017 07:37:05 +0000
Message-ID: <27138.rc125829649@nixpkgs.nixlore.dev>
In-Reply-To: <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r125829649
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ln -s $out/bin/gildas-wrapper.sh $out/bin/`basename $i`
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Radioastronomy data analysis software";
> +    longDescription = ''
> +      GILDAS is a collection of state-of-the-art softwares

Replace softwares with software.
