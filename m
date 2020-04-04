From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 04 Apr 2020 15:49:24 +0000
Message-ID: <83224.rc403484681@nixpkgs.nixlore.dev>
In-Reply-To: <83224.rc403459352@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.rc403459352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r403484681
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cadical";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arminbiere";
> +    repo = pname;
> +    rev = "92d72896c49b30ad2d50c8e1061ca0681cd23e60";

Thank you for reviewing! I revised it.
