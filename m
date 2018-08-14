From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding new package: Wavebox
Date: Tue, 14 Aug 2018 13:53:21 +0000
Message-ID: <45021.rc209959454@nixpkgs.nixlore.dev>
In-Reply-To: <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev> <45021.patch.35a7d97589af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021#discussion_r209959454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Wavebox messaging application";
> +    homepage = https://wavebox.io;
> +    license = licenses.mpl20;
> +    platforms = ["x86_64-linux"];
> +    hydraPlatforms = [];

Do you want to maintain this? https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer
