From: "cptrodolfox" <cptrodolfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotenv: fix broken package
Date: Tue, 12 Nov 2019 13:47:59 +0000
Message-ID: <73256.rc345213197@nixpkgs.nixlore.dev>
In-Reply-To: <73256.rc345211202@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev> <73256.rc345211202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256#discussion_r345213197
X-GitHub-Login: cptrodolfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -275,6 +275,7 @@ self: super: {
>    dlist = dontCheck super.dlist;
>    docopt = dontCheck super.docopt;                      # http://hydra.cryp.to/build/499172/log/raw
>    dom-selector = dontCheck super.dom-selector;          # http://hydra.cryp.to/build/497670/log/raw
> +  dotenv = dontCheck super.dotenv;

That comment is ok?
