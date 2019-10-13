From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Sun, 13 Oct 2019 01:15:19 +0000
Message-ID: <70971.rc334258700@nixpkgs.nixlore.dev>
In-Reply-To: <70971.patch.d50116f49c66@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev> <70971.patch.d50116f49c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#discussion_r334258700
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -1,13 +1,13 @@
> [...]
>    pname = "devilutionx";
>  
>    src = fetchFromGitHub {
>      owner = "diasurgical";
>      repo = "devilutionX";
> -    rev = "b2f358874705598ec139f290b21e340c73d250f6";
> -    sha256 = "0s812km118qq5pzlzvzfndvag0mp6yzvm69ykc97frdiq608zw4f";
> +    rev = "88039e9a21f708f07fc0922e5beb96820b5ad607";

`rev = version;`?
