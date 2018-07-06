From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Fri, 06 Jul 2018 08:04:43 +0000
Message-ID: <43069.rc200578071@nixpkgs.nixlore.dev>
In-Reply-To: <43069.rc200555428@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev> <43069.rc200555428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200578071
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18413,6 +18413,8 @@ with pkgs;
>      vte = gnome3.vte-ng;
>    };
>  
> +  termtosvg = callPackage ../tools/misc/termtosvg { };

Yeah you are right. Sorry for the noise.
