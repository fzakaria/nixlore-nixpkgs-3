From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pazi: init at 0.2.0
Date: Sat, 27 Apr 2019 04:43:03 +0000
Message-ID: <60303.rc279143140@nixpkgs.nixlore.dev>
In-Reply-To: <60303.patch.b238684058a0@nixpkgs.nixlore.dev>
References: <60303@nixpkgs.nixlore.dev> <60303.patch.b238684058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60303#discussion_r279143140
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3941,6 +3941,7 @@ in
>    lolcat = callPackage ../tools/misc/lolcat { };
>  
>    lsd = callPackage ../tools/misc/lsd { };
> +  pazi = callPackage ../tools/misc/pazi { };

Please keep it looking nice and add an empty line next before, if it's not related to `lsd`. :)
