From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Mon, 29 Apr 2019 07:44:48 +0000
Message-ID: <60380.rc279261179@nixpkgs.nixlore.dev>
In-Reply-To: <60380.rc279217946@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.rc279217946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r279261179
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontBuild = true;
> +  dontStrip = true;
> +
> +  buildInputs = [ nss xorg.libxkbfile ];
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {

Ah i didn't realise, I'm not really sure on this one
