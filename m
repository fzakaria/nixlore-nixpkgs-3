From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pangolin: init at 2017-08-02
Date: Tue, 08 Aug 2017 21:03:41 +0000
Message-ID: <28035.rc132031565@nixpkgs.nixlore.dev>
In-Reply-To: <28035.patch.7cd44aeeef93@nixpkgs.nixlore.dev>
References: <28035@nixpkgs.nixlore.dev> <28035.patch.7cd44aeeef93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28035#discussion_r132031565
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8179,6 +8179,9 @@ with pkgs;
>    cairomm = callPackage ../development/libraries/cairomm { };
>  
>    pango = callPackage ../development/libraries/pango { };
> +
> +  pangolin = callPackage ../development/libraries/pangolin { };

ordering looks good to me.
