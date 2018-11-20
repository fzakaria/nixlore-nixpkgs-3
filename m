From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:02:42 +0000
Message-ID: <50747.rc235088907@nixpkgs.nixlore.dev>
In-Reply-To: <50747.rc234814674@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.rc234814674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235088907
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19641,6 +19643,8 @@ with pkgs;
>  
>    vym = qt5.callPackage ../applications/misc/vym { };
>  
> +  wavepack = callPackage ../development/libraries/WavePack { };

Dropped this commit: already in nixpkgs with the correct name.
