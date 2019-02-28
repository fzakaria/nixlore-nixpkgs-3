From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Thu, 28 Feb 2019 11:07:49 +0000
Message-ID: <56428.rc261146505@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260582277@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261146505
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9016,6 +9016,8 @@ in
>  
>    phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
>  
> +  ping = callPackages ../development/web/ping { };

I totally agree with you, I actually wanted to put the app under ```applications/networking``` before I discover that ```postman``` was under ```development/web```

What should I do then ? Keeping consistency with the actual organization or move ```ping``` under ```applications/networking``` to better agree with the manual ?
