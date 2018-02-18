From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Some QuantStack libraries
Date: Sun, 18 Feb 2018 16:00:49 +0000
Message-ID: <35096.rc168956294@nixpkgs.nixlore.dev>
In-Reply-To: <35096.rc168956124@nixpkgs.nixlore.dev>
References: <35096@nixpkgs.nixlore.dev> <35096.rc168956124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35096#discussion_r168956294
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +let
> +  pname = "gast";
> +  version = "0.2.0";
> +in buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/serge-sans-paille/gast/archive/master.zip";

Yeah, but it doesn't have any release or tag. Should I go for a commit?
