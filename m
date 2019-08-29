From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 18:35:45 +0000
Message-ID: <67667.rc319215213@nixpkgs.nixlore.dev>
In-Reply-To: <67667.patch.ee7c590b605d@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev> <67667.patch.ee7c590b605d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#discussion_r319215213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -87,6 +87,7 @@ in
>    flatpak = handleTest ./flatpak.nix {};
>    flatpak-builder = handleTest ./flatpak-builder.nix {};
>    fluentd = handleTest ./fluentd.nix {};
> +  fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};

I think this should be a test in the release?
