From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions: init vim, github, theme-onelight
Date: Wed, 12 Dec 2018 20:13:05 +0000
Message-ID: <51921.rc241168982@nixpkgs.nixlore.dev>
In-Reply-To: <51921.patch.e557e17be99a@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev> <51921.patch.e557e17be99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921#discussion_r241168982
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -28,4 +28,11 @@ rec {
> [...]
>    WakaTime.vscode-wakatime = callPackage ./wakatime {};
> +
> +  vscodevim.vim = callPackage ./vim {};
> +
> +  github.vscode-pull-request-github = callPackage ./github {};
> +
> +  akamud.vscode-theme-onelight = callPackage ./theme-onelight {};
> +

Nitpick: can we do order alphabetic by namespace name? :)
