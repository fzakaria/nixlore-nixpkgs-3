From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeek: 2.5.5 -> 3.0.0
Date: Tue, 01 Oct 2019 21:19:44 +0000
Message-ID: <70046.rc330281125@nixpkgs.nixlore.dev>
In-Reply-To: <70046.patch.0449518afbf2@nixpkgs.nixlore.dev>
References: <70046@nixpkgs.nixlore.dev> <70046.patch.0449518afbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70046#discussion_r330281125
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1196,9 +1196,7 @@ in
>  
>    brltty = callPackage ../tools/misc/brltty { };
>  
> -  bro = callPackage ../applications/networking/ids/bro {
> -    openssl = openssl_1_0_2;
> -  };
> +  zeek = callPackage ../applications/networking/ids/zeek { };

nit: It would be nice to retain the alphabetical order.
