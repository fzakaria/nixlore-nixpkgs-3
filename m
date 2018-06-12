From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Tue, 12 Jun 2018 16:42:55 +0000
Message-ID: <41782.rc194810504@nixpkgs.nixlore.dev>
In-Reply-To: <41782.rc194644907@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev> <41782.rc194644907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#discussion_r194810504
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13603,6 +13603,13 @@ with pkgs;
>        ];
>    };
>  
> +  linux_hardkernel_4_14 = callPackages ../os-specific/linux/kernel/linux-hardkernel-4.14.nix {

Ugh, you're totally right. Thanks! Fixed.
