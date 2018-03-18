From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 15:28:26 +0000
Message-ID: <37326.rc175292808@nixpkgs.nixlore.dev>
In-Reply-To: <37326.r104800937@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.r104800937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175292808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/open-orienteering-mapper/default.nix b/pkgs/applications/gis/open-orienteering-mapper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    '';
> +
> +  meta = {
> +    description = ''
> +      OpenOrienteering Mapper is an orienteering mapmaking program
> +      and provides a free alternative to the existing proprietary solution.
> +    '';
> +    homepage = http://www.openorienteering.org/apps/mapper/;

Use https
