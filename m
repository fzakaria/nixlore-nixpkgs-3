From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quick-der library, asn2quickder + hexio tools
Date: Sun, 09 Oct 2016 20:42:10 +0000
Message-ID: <17579.rc82531088@nixpkgs.nixlore.dev>
In-Reply-To: <17579.rc82140622@nixpkgs.nixlore.dev>
References: <17579@nixpkgs.nixlore.dev> <17579.rc82140622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17579#discussion_r82531088
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickder/default.nix b/pkgs/development/libraries/quickder/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    sha256 = "0dh4gqhfbw041gxkwn48l2s438awng302ndff364dl4adwllk2nc";
> +    rev = "version-${version}";
> +    owner = "vanrein";
> +    repo = "quick-der";
> +  };
> +
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" ];

Have removed them, and updated the packages to their latest version.
