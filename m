From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: default to subversion_1_10
Date: Thu, 09 Aug 2018 05:16:06 +0000
Message-ID: <44800.rc208808401@nixpkgs.nixlore.dev>
In-Reply-To: <44800.patch.3d84267a8046@nixpkgs.nixlore.dev>
References: <44800@nixpkgs.nixlore.dev> <44800.patch.3d84267a8046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44800#discussion_r208808401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18498,7 +18498,7 @@ with pkgs;
>      })
>      subversion18 subversion19 subversion_1_10;
>  
> -  subversion = pkgs.subversion19;

Looking at the changelog it also seems that `subversion19` is not an LTS release, so we probably want to remove it before the next release.
