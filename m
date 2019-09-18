From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contrast: init at 0.0.2
Date: Wed, 18 Sep 2019 16:09:09 +0000
Message-ID: <69030.rc325765524@nixpkgs.nixlore.dev>
In-Reply-To: <69030.rc325764097@nixpkgs.nixlore.dev>
References: <69030@nixpkgs.nixlore.dev> <69030.rc325764097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69030#discussion_r325765524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1402,6 +1402,8 @@ in
>  
>    clipster = callPackage ../tools/misc/clipster { };
>  
> +  contrast = callPackage ../applications/accessibility/contrast { };

Yeah, I was surprised this name was not already taken in nixpkgs. And apparently `palette` is not either.
