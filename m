From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sat, 03 Feb 2018 23:50:46 +0000
Message-ID: <34572.rc165828912@nixpkgs.nixlore.dev>
In-Reply-To: <34572.patch.1394c852e253@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev> <34572.patch.1394c852e253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#discussion_r165828912
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1893,6 +1893,8 @@ with pkgs;
>    };
>    doomseeker = callPackage ../applications/misc/doomseeker { };
>  
> +  doom-bcc-git = callPackage ../games/zdoom/bcc-git.nix { };

Please remove `-git` suffix here. We use `Unstable` if we have both version of the software.
