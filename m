From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wpsoffice: 11.1.0.9080 -> 11.1.0.9505
Date: Tue, 14 Apr 2020 12:21:37 +0000
Message-ID: <85211.rc408091902@nixpkgs.nixlore.dev>
In-Reply-To: <85211.patch.a20cc371e576@nixpkgs.nixlore.dev>
References: <85211@nixpkgs.nixlore.dev> <85211.patch.a20cc371e576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85211#discussion_r408091902
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -1,67 +1,112 @@
> [...]
> -    zlib
> -    freetype
> -    libICE
> -    cups
> -    libXrender
> -    libxcb
> -
> +  buildInputs = with xorg; [

putting which output here shouldn't be needed, I believe
i.e `.lib`
