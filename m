From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 10 Mar 2018 22:24:02 +0000
Message-ID: <36711.rc173636981@nixpkgs.nixlore.dev>
In-Reply-To: <36711.patch.f2b1261ee13b@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev> <36711.patch.f2b1261ee13b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#discussion_r173636981
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6576,18 +6576,16 @@ with pkgs;
> [...]
> +  mono = mono4;
> +
> +  mono4 = mono40;
>  
>    mono40 = callPackage ../development/compilers/mono/4.0.nix {
>      inherit (darwin) libobjc;
>      inherit (darwin.apple_sdk.frameworks) Foundation;
>    };

Then this one can be dropped as well.
