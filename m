From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 13:05:37 +0000
Message-ID: <33903.rc161750401@nixpkgs.nixlore.dev>
In-Reply-To: <33903.rc161687626@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.rc161687626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161750401
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
> @@ -0,0 +1,279 @@
> [...]
> +rec {
> +mediator_lua = buildLuaPackage rec {
> +meta={
> +homepage="http://olivinelabs.com/mediator_lua/";
> +license=stdenv.lib.licenses.mit;
> +description="Event handling through channels"; }
> +;
> +src= fetchurl {

I will try to see what i can do in lua but I would rather run some nix prettifier. Any experience with https://github.com/Gabriel439/nixfmt or other advice ?
