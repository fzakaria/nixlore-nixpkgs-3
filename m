From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebayes: init at 1.1.0
Date: Thu, 22 Dec 2016 12:30:39 +0000
Message-ID: <21225.rc93614860@nixpkgs.nixlore.dev>
In-Reply-To: <21225.patch.9d9bd459970e@nixpkgs.nixlore.dev>
References: <21225@nixpkgs.nixlore.dev> <21225.patch.9d9bd459970e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21225#discussion_r93614860
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/freebayes/default.nix b/pkgs/applications/science/biology/freebayes/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name    = "freebayes-${version}";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "ekg";
> +    repo   = "freebayes";
> +    # rev    = "v${version}";

can you restore the rev? that should be working
