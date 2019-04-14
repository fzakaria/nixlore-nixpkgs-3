From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Sun, 14 Apr 2019 12:03:20 +0000
Message-ID: <58960.rc275153601@nixpkgs.nixlore.dev>
In-Reply-To: <58960.rc272304117@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.rc272304117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r275153601
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "crumbs";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub
> +    { owner = "fasseg";
> +      repo = "crumbs";
> +      rev = "2ac7a909e66cff019acaa0566be721e3696f0bce";

@Thesola10 can you please address the 0.0.3 release comment?
