From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 16:57:06 +0000
Message-ID: <85039.rc693529143@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528460@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693529143
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/error-inject/default.nix b/pkgs/os-specific/linux/error-inject/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      platforms = platforms.linux;
> +      maintainers = [ maintainers.evils ];
> +    };
> +  };
> +
> +  aer-inject = stdenv.mkDerivation rec {
> +    pname = "aer-inject";
> +    version = "9bd5e2c";

should this be the date of the commit, or the date i packaged it on?
