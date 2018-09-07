From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Fri, 07 Sep 2018 23:16:02 +0000
Message-ID: <46062.rc216108022@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216108022
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4521,6 +4521,8 @@ with pkgs;
>  
>    patchutils = callPackage ../tools/text/patchutils { };
>  
> +  patchwork = callPackage ../applications/networking/scuttlebutt/patchwork { };

We have `patchwork-classic = callPackage ../applications/networking/ssb/patchwork-classic { };`

Any reason for using `scuttlebutt` over `ssb` in the pathname? (Other than missing it.)
