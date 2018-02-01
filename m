From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Thu, 01 Feb 2018 10:28:32 +0000
Message-ID: <33853.rc165312967@nixpkgs.nixlore.dev>
In-Reply-To: <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r165312967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "A SSH CA management suite";
> +    homepage = "https://gravitational.com/teleport/";
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.tomberek ];

@kimburgess do you also want to maintain this package?
