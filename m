From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Many packages used in computer animation industry
Date: Tue, 17 Oct 2017 11:49:06 +0000
Message-ID: <30503.rc145105350@nixpkgs.nixlore.dev>
In-Reply-To: <30503.rc145104531@nixpkgs.nixlore.dev>
References: <30503@nixpkgs.nixlore.dev> <30503.rc145104531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30503#discussion_r145105350
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexrid/default.nix b/pkgs/development/libraries/openexrid/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +stdenv.mkDerivation rec
> +{
> +  name = "openexrid-${version}";
> +  version = "2017-09-17";
> +
> +  src = fetchurl {
> +    url = "https://github.com/MercenariesEngineering/openexrid/archive/bec0081548a096f9bcdd1504970c96264b0fc050.zip";

And actually it was written inside `CONTRIBUTING.md`. Sorry, I'm fixing that.
