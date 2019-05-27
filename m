From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 01:23:12 +0000
Message-ID: <61817.rc287624500@nixpkgs.nixlore.dev>
In-Reply-To: <61817.rc287622118@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.rc287622118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287624500
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "docear";
> +  version = "1.2";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "http://docear.org/downloads/docear_linux.tar.gz";

Yes, but unfortunately, as mentioned in the commit message and the website, stable urls are only available for older versions.
