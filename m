From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenomapper: init 1.0.2
Date: Mon, 19 Aug 2019 11:30:59 +0000
Message-ID: <64322.rc315162871@nixpkgs.nixlore.dev>
In-Reply-To: <64322.patch.3f83cbf5385b@nixpkgs.nixlore.dev>
References: <64322@nixpkgs.nixlore.dev> <64322.patch.3f83cbf5385b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64322#discussion_r315162871
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/xenomapper/default.nix b/pkgs/applications/science/biology/xenomapper/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0mnmfzlq5mhih6z8dq5bkx95vb8whjycz9mdlqwbmlqjb3gb3zhr";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "http://github.com/genomematt/xenomapper";
> +    description = "Xenomapper is a utility for post processing mapped reads that have been aligned to a primary genome and a secondary genome and binning reads into species specific, multimapping in each species, unmapped and unassigned bins";

Please do not use the application name in description.
