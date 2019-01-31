From: "nphilou" <nphilou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-201106w: init at 1.0.1
Date: Thu, 31 Jan 2019 19:59:26 +0000
Message-ID: <54332.rc252818435@nixpkgs.nixlore.dev>
In-Reply-To: <54332.rc252480724@nixpkgs.nixlore.dev>
References: <54332@nixpkgs.nixlore.dev> <54332.rc252480724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54332#discussion_r252818435
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201106w/default.nix b/pkgs/misc/drivers/epson-201106w/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  filterVersion = "1.0.0";
> +in
> +  stdenv.mkDerivation {
> +
> +    name = "epson-201106w-${version}";
> +
> +    src = fetchurl {
> +      url = "http://a1227.g.akamai.net/f/1227/40484/7d/download.ebz.epson.net/dsc/f/01/00/01/68/59/dee56db137975af6e7bec719f5eabffbf26ff248/epson-inkjet-printer-201106w-${version}-1lsb3.2.src.rpm";

The file I linked isn't the same, it contains important sources files. The URL comes from Epson official website.
