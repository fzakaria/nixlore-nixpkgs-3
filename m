From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rosie init at unstable 2020-01-11
Date: Tue, 21 Jan 2020 17:02:02 +0000
Message-ID: <77777.rc369126487@nixpkgs.nixlore.dev>
In-Reply-To: <77777.rc367006700@nixpkgs.nixlore.dev>
References: <77777@nixpkgs.nixlore.dev> <77777.rc367006700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77777#discussion_r369126487
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rosie/default.nix b/pkgs/tools/text/rosie/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, libbsd
> +, readline
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rosie";
> +  version = "unstable-2020-01-11";
> +  src = fetchgit {

I did have an alternative, which used fetchFromGitLab/fetchFromGitHub with the submodules, perhaps I should resurrect it: https://github.com/KoviRobi/nixpkgs/commit/0dcbc21569fa58911ff29858875e4de6b7d3fe16
