From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 18:42:52 +0000
Message-ID: <42062.rc195831042@nixpkgs.nixlore.dev>
In-Reply-To: <42062.rc195829001@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev> <42062.rc195829001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#discussion_r195831042
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/elisa/default.nix b/pkgs/applications/audio/elisa/default.nix
> @@ -12,7 +12,7 @@ mkDerivation rec {
>    src = fetchFromGitHub {
>      owner  = "KDE";
>      repo   = "elisa";
> -    rev    = version;
> +    rev    = "v${version}";

Hmm, I was building locally and It failed with 404 without this. I also noticed that this builds fine without any of the recent KDE upgrades...
