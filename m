From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 14:26:49 +0000
Message-ID: <33263.rc159156903@nixpkgs.nixlore.dev>
In-Reply-To: <33263.r86063314@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev> <33263.r86063314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263#discussion_r159156903
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -32184,7 +32184,7 @@ self: {
>         executableHaskellDepends = [
>           base criterion optparse-applicative process silently text turtle
>         ];
> -       homepage = "http://github.com/Gabriel439/bench";
> +       homepage = "https://github.com/Gabriel439/bench";

Please don't edit auto-generated files. See the first line of this module.
