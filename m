From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 01:25:42 +0000
Message-ID: <76112.rc360619960@nixpkgs.nixlore.dev>
In-Reply-To: <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360619960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -110,8 +105,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    # NOTE: 2018-12-27: Check NixOS HandBrake test if changing
> +  # NOTE: The -ldl flag was fixed upstream for a release after 1.3.0

Could you move it inside the list, just before the relevant line?
