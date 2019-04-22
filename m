From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pandoc-imagine: init at unstable-2018-11-19
Date: Mon, 22 Apr 2019 20:56:11 +0000
Message-ID: <59816.rc277433954@nixpkgs.nixlore.dev>
In-Reply-To: <59816.patch.361a138f5ad3@nixpkgs.nixlore.dev>
References: <59816@nixpkgs.nixlore.dev> <59816.patch.361a138f5ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59816#discussion_r277433954
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-imagine/default.nix b/pkgs/tools/misc/pandoc-imagine/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "pandoc-imagine";
> +  version = "unstable-2018-11-19";
> +
> +  src = fetchFromGitHub {
> +    repo = "imagine";
> +    owner = "hertogp";
> +    rev = "cc9be85";

You should use the full revision instead
