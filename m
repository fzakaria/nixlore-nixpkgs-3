From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Fri, 16 Aug 2019 22:59:11 +0000
Message-ID: <66730.rc314914782@nixpkgs.nixlore.dev>
In-Reply-To: <66730.rc314907520@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.rc314907520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314914782
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  buildInputs = with pkgs; [ openssl pkgconfig ];
> +
> +  cargoSha256 = "126y8q19qr37wrj6x4hqh0v7nqr9yfrycwqfgdlaw6i33gb0qam9";
> +
> +  meta = with stdenv.lib; {
> +    description = "The cross-shell prompt for astronauts";

You are totally right. Thanks
