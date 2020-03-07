From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sat, 07 Mar 2020 01:19:50 +0000
Message-ID: <80113.rc389212368@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r389212368
X-GitHub-Login: infinisil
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

From the repo I see that the license is MIT
