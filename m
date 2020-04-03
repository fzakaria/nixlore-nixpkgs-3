From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 14:02:53 +0000
Message-ID: <84004.rc403027959@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402646778@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402646778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403027959
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    buildInputs = [ guile ];
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "guile-git";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/${pname}/${pname}/-/archive/v${version}/${pname}-v${version}.tar.gz";

See above :p nitpick becomes irrelevant now, but I'll bear it in mind. I had similar feelings.
