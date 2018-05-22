From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix-prefetch-github
Date: Tue, 22 May 2018 11:11:50 +0000
Message-ID: <39214.rc189862108@nixpkgs.nixlore.dev>
In-Reply-To: <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
References: <39214@nixpkgs.nixlore.dev> <39214.patch.aca3198c7008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39214#discussion_r189862108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-prefetch-github/default.nix b/pkgs/build-support/nix-prefetch-github/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "nix-prefetch-github";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "seppeljordan";
> +    repo = "nix-prefetch-github";
> +    rev = "b12ab7fe187924d8536d27b2ddf3bcccd2612b32";

Please create tags in your GitHub repo.
