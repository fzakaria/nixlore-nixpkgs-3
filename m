From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Wed, 20 Sep 2017 01:40:03 +0000
Message-ID: <29577.rc139858240@nixpkgs.nixlore.dev>
In-Reply-To: <29577.rc139858160@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev> <29577.rc139858160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#discussion_r139858240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11548,6 +11548,8 @@ with pkgs;
>      erlang = erlang_basho_R16B02;
>    };
>  
> +  icinga2_client = callPackage ../servers/monitoring/icinga2/client.nix { };

This is how upstream names it.
