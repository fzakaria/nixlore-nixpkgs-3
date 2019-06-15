From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] habitat: 0.32.2 -> 0.82.0
Date: Sat, 15 Jun 2019 01:16:30 +0000
Message-ID: <63105.rc294029554@nixpkgs.nixlore.dev>
In-Reply-To: <63105.rc293629024@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev> <63105.rc293629024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105#discussion_r294029554
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -33,8 +31,7 @@ buildRustPackage rec {
>      description = "An application automation framework";
>      homepage = https://www.habitat.sh;
>      license = licenses.asl20;
> -    maintainers = [ maintainers.rushmorem ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> -    broken = true; # mark temporary as broken due git dependencies
> +    maintainers = [ maintainers.boj maintainers.rushmorem ];
> +    platforms = [ "x86_64-linux" ];

Understood. It should work with the proposed changes!
