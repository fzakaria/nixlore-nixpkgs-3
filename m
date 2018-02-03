From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slade-git: init at 2018.01.29
Date: Sat, 03 Feb 2018 23:45:19 +0000
Message-ID: <34571.rc165828807@nixpkgs.nixlore.dev>
In-Reply-To: <34571.patch.5fecc07932ef@nixpkgs.nixlore.dev>
References: <34571@nixpkgs.nixlore.dev> <34571.patch.5fecc07932ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34571#discussion_r165828807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1897,6 +1897,10 @@ with pkgs;
>      wxGTK = wxGTK30;
>    };
>  
> +  slade-git = callPackage ../applications/misc/slade/git.nix {

`sladeUnstable` is the naming convention here.
