From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapnotify: added in all-packages.nix
Date: Fri, 22 Jun 2018 19:04:04 +0000
Message-ID: <42389.rc197540857@nixpkgs.nixlore.dev>
In-Reply-To: <42389.patch.4509fdba3f78@nixpkgs.nixlore.dev>
References: <42389@nixpkgs.nixlore.dev> <42389.patch.4509fdba3f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42389#discussion_r197540857
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16559,6 +16559,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices;
>    });
>  
> +  imapnotify = nodePackages.imapnotify;

Can you do inherit here instead? Eventually I want to merge all of these & that makes it a little cleaner.
