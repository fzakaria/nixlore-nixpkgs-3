From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Support fetching docker images from V2 registries
Date: Fri, 02 Feb 2018 10:50:01 +0000
Message-ID: <32248.rc165614127@nixpkgs.nixlore.dev>
In-Reply-To: <32248.patch.6c9de3f6009f@nixpkgs.nixlore.dev>
References: <32248@nixpkgs.nixlore.dev> <32248.patch.6c9de3f6009f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32248#discussion_r165614127
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -998,5 +998,4 @@ self: super: {
>        cp $data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}/*/*.info $out/share/info/
>      '';
>    });
> -

That change doesn't seem useful. :-)
