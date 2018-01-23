From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mrtrix3: init at 0.3.16
Date: Tue, 23 Jan 2018 12:13:12 +0000
Message-ID: <33892.rc163224942@nixpkgs.nixlore.dev>
In-Reply-To: <33892.patch.765efa3b53f2@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev> <33892.patch.765efa3b53f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892#discussion_r163224942
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18870,6 +18870,8 @@ with pkgs;
>  
>    mrbayes = callPackage ../applications/science/biology/mrbayes { };
>  
> +  mrtrix3 = callPackage ../applications/science/biology/mrtrix { };

You should use `qt56.callPackage` here instead of `callPackage`.
