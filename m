From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: add support for python plugin
Date: Sun, 03 Jun 2018 19:14:56 +0000
Message-ID: <41357.rc192599596@nixpkgs.nixlore.dev>
In-Reply-To: <41357.rc192421886@nixpkgs.nixlore.dev>
References: <41357@nixpkgs.nixlore.dev> <41357.rc192421886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41357#discussion_r192599596
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -41,18 +41,19 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  patches = [ ./mime.patch ];
> +  patches = [ ./mime.patch ./disable-python-detection.patch ];

Done. Thanks for all your input! This is definitely cleaner.
