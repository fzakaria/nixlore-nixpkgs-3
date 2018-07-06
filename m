From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Fri, 06 Jul 2018 08:02:12 +0000
Message-ID: <43069.rc200577502@nixpkgs.nixlore.dev>
In-Reply-To: <43069.rc200555428@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev> <43069.rc200555428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200577502
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18413,6 +18413,8 @@ with pkgs;
>      vte = gnome3.vte-ng;
>    };
>  
> +  termtosvg = callPackage ../tools/misc/termtosvg { };

I thought that `callPackage` is fine in this case if I understand threads like this correctly: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377682877
