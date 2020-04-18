From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdegraphics-thumbnailers: Add patch for thumbnail.so hang.
Date: Sat, 18 Apr 2020 17:39:27 +0000
Message-ID: <85494.rc410727636@nixpkgs.nixlore.dev>
In-Reply-To: <85494.patch.57e6799d9079@nixpkgs.nixlore.dev>
References: <85494@nixpkgs.nixlore.dev> <85494.patch.57e6799d9079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85494#discussion_r410727636
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdegraphics-thumbnailers.nix b/pkgs/applications/kde/kdegraphics-thumbnailers.nix
> @@ -9,6 +9,7 @@ mkDerivation {
>      license = [ lib.licenses.lgpl21 ];
>      maintainers = [ lib.maintainers.ttuegel ];
>    };
> +  patches = [ ./kdegraphics-thumbnailers-fix-hang.patch ];

can we get the details of the bug fix linked here as a reference?
