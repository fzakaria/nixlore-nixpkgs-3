From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update-source: init at 0.3.0
Date: Sun, 12 Feb 2017 11:19:08 +0000
Message-ID: <22660.rc100689304@nixpkgs.nixlore.dev>
In-Reply-To: <22660.patch.892fd83ec8ec@nixpkgs.nixlore.dev>
References: <22660@nixpkgs.nixlore.dev> <22660.patch.892fd83ec8ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22660#discussion_r100689304
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-update-source/default.nix b/pkgs/tools/package-management/nix-update-source/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +        --set repo nix-update-source \
> +        --set type fetchFromGitHub \
> +        --set rev 'version-{version}' \
> +        --modify-nix default.nix
> +    '';
> +  };
> +  meta = {
> +    description = "Utility to autimate updating of nix derivation sources";

typo "autimate"
