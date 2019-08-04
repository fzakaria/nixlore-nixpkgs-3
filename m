From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 09:49:20 +0000
Message-ID: <65853.rc310379337@nixpkgs.nixlore.dev>
In-Reply-To: <65853.rc310367276@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.rc310367276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310379337
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8202,6 +8202,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
>    };
>  
> +  sagittariusScheme = callPackage ../development/compilers/sagittarius-scheme {};

Done.
