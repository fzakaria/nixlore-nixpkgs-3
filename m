From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: init 9.0.0
Date: Tue, 25 Feb 2020 07:01:48 +0000
Message-ID: <80897.rc383690561@nixpkgs.nixlore.dev>
In-Reply-To: <80897.rc383404913@nixpkgs.nixlore.dev>
References: <80897@nixpkgs.nixlore.dev> <80897.rc383404913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80897#discussion_r383690561
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      --prefix PATH ":" ${jre}/bin ;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://www.keycloak.org/";
> +    description = "Open Source Identity and Access Management For Modern Applications and Services";
> +    license     = licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.ngerstle ];

Fixed, thank you.
