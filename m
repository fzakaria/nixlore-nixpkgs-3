From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rclone-browser: init at 1.2
Date: Tue, 07 Aug 2018 06:07:37 +0000
Message-ID: <44589.rc208107787@nixpkgs.nixlore.dev>
In-Reply-To: <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev> <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589#discussion_r208107787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18129,7 +18129,8 @@ with pkgs;
>    };
>  
>    rclone = callPackage ../applications/networking/sync/rclone { };
> -
> +  rclone-browser = callPackage ../applications/networking/sync/rclone/browser.nix { };

one empty line inbetween please
