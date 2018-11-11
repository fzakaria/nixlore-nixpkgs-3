From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dRonin: init at 2018-06-30. breakpad: init at 2018-07-06
Date: Sun, 11 Nov 2018 22:37:41 +0000
Message-ID: <43572.rc232507795@nixpkgs.nixlore.dev>
In-Reply-To: <43572.patch.7403ec028610@nixpkgs.nixlore.dev>
References: <43572@nixpkgs.nixlore.dev> <43572.patch.7403ec028610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43572#discussion_r232507795
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15664,6 +15666,8 @@ with pkgs;
>      inherit (gnome3) gtksourceview;
>    };
>  
> +  dronin = callPackage ../applications/science/robotics/dronin { };

This will need to be fixed, see c327df544ae0875ce71b0a82ae7a650a8e34a268 and aa4707fc3449192b961bfd2dfc16b9042df0d7f3
