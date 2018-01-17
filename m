From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 07:05:09 +0000
Message-ID: <33886.rc161969839@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.a0854a8230dc@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.a0854a8230dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161969839
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "05d8zpjcm13lldkzcxafkabllzgv10nrhgfazsrag9l2bqpgryqd";
> +  };
> +
> +  nativeBuildInputs = [
> +    boost
> +    cmake
> +    pkgconfig
> +    python

Are `boost`, `python` and `ragel` build-time only dependencies in this case? Perhaps they are, I just wanted to make sure.
