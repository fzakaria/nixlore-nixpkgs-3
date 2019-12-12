From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 13:21:11 +0000
Message-ID: <75505.rc357140375@nixpkgs.nixlore.dev>
In-Reply-To: <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r357140375
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +    ln -s $out/opt/teams/teams $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Microsoft Teams";
> +    homepage = "https://teams.microsoft.com";
> +    license = licenses.unfree;

can we add downloadPage = "https://teams.microsoft.com/downloads";?
