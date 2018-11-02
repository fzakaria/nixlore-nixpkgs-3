From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 10:00:19 +0000
Message-ID: <49429.rc230321464@nixpkgs.nixlore.dev>
In-Reply-To: <49429.patch.78dbe6954362@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev> <49429.patch.78dbe6954362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#discussion_r230321464
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosmium/default.nix b/pkgs/development/libraries/libosmium/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ protozero zlib bzip2 expat boost ];
> +
> +
> +  meta = {
> +    description = "Fast and flexible C++ library for working with OpenStreetMap data";
> +    homepage = "https://osmcode.org/libosmium/";
> +    licence = stdenv.lib.licences.boost;
> +    maintainers = with stdenv.maintainers; [ das-g ];

`stdenv.lib.maintainers`
