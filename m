From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 16:10:47 +0000
Message-ID: <85417.rc410324492@nixpkgs.nixlore.dev>
In-Reply-To: <85417.rc409981958@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.rc409981958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410324492
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1501,4 +1502,28 @@ self: super: {
> [...]
> +  provenience = markBroken super.provenience;
> +  refractor = markBroken super.refractor;
> +  shwifty = markBroken super.shwifty;
> +  smallcheck-kind-generics = markBroken super.smallcheck-kind-generics;
> +  traversal-template = markBroken super.traversal-template;
> +  vector-text = markBroken super.vector-text;
> +  zbar = markBroken super.zbar;
> +

@cdepillabout What about stable? I had @disassembler do this because I knew on master these are semi-automatically marked broken, but we both had no idea about stable.
