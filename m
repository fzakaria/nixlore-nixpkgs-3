From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: init at 0.11.0
Date: Thu, 27 Dec 2018 05:20:28 +0000
Message-ID: <52876.rc244084241@nixpkgs.nixlore.dev>
In-Reply-To: <52876.rc244082440@nixpkgs.nixlore.dev>
References: <52876@nixpkgs.nixlore.dev> <52876.rc244082440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52876#discussion_r244084241
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -700,6 +700,8 @@ in
>  
>    deskew = callPackage ../applications/graphics/deskew { };
>  
> +  detect-secrets = pythonPackages.callPackage ../development/tools/detect-secrets { };

no special reason, I wouldn't mind changing it if you prefer it
