From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:36:27 +0000
Message-ID: <64705.rc303209406@nixpkgs.nixlore.dev>
In-Reply-To: <64705.rc303209016@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.rc303209016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209406
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "--set-default WINESERVER ${wineWowPackages.minimal}/bin/wineserver"
> +    "--prefix PATH : ${lib.makeBinPath [ winetricks gnome3.zenity ]}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple wrapper for running Winetricks commands for Proton-enabled games";
> +    homepage = https://github.com/Matoking/protontricks;
> +    repositories.git = https://github.com/Matoking/protontricks.git;

Done. I modified the commits and force pushed the changes. Would it be better to add a new commit instead for future reference?
