From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 19:16:45 +0000
Message-ID: <87083.rc421031913@nixpkgs.nixlore.dev>
In-Reply-To: <87083.rc420983387@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev> <87083.rc420983387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#discussion_r421031913
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25207,6 +25207,8 @@ in
>      libusb = libusb1;
>    };
>  
> +  cnijfilter-common = callPackage ../misc/cups/drivers/cnijfilter-common {};
> +

Done.
