From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 19:19:51 +0000
Message-ID: <53769.rc246888646@nixpkgs.nixlore.dev>
In-Reply-To: <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246888646
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      '';
> +
> +  buildInputs = [ unzip pkgs.makeWrapper ];
> +
> +  # phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included.";

This should not end with a period according to https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
