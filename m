From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasmail: init at 2019-08-24
Date: Mon, 30 Sep 2019 12:40:37 +0000
Message-ID: <69866.rc329553823@nixpkgs.nixlore.dev>
In-Reply-To: <69866.rc329505794@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev> <69866.rc329505794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866#discussion_r329553823
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, cairo
> +, gtk2
> +}:
> +
> +buildGoModule rec {
> +  pname = "hasmail";
> +  version = "2019-08-24";
> +  name = "${pname}-${version}-unstable";

According to e.g `xsel`, you are right.
