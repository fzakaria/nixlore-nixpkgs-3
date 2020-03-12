From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Thu, 12 Mar 2020 13:31:19 +0000
Message-ID: <80113.rc391621397@nixpkgs.nixlore.dev>
In-Reply-To: <80113.rc389212368@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.rc389212368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r391621397
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    cp hosts $out
> +  '';
> +  
> +  meta = with lib;{
> +    homepage = "https://github.com/StevenBlack/hosts";
> +    description = "Extending and consolidating hosts files from several well-curated sources";
> +    license = licenses.unfreeRedistributable;

Yeah,but the sources from which the repo get the files are not

https://github.com/StevenBlack/hosts#sources-of-hosts-data-unified-in-this-variant
