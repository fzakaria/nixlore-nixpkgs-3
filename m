From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clutter, cogl: remove old versions
Date: Tue, 27 Sep 2016 06:56:16 +0000
Message-ID: <18988.rc80629810@nixpkgs.nixlore.dev>
In-Reply-To: <18988.patch.fc39a9a314ff@nixpkgs.nixlore.dev>
References: <18988@nixpkgs.nixlore.dev> <18988.patch.fc39a9a314ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18988#discussion_r80629810
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
> @@ -1,32 +1,32 @@
> [...]
>      ];
>  
>    configureFlags = [ "--enable-introspection" ]; # needed by muffin AFAIK
>  
>    #doCheck = true; # no tests possible without a display
>  
>    meta = {
> -    description = "Library for creating fast, dynamic graphical user interfaces";

Conventions is not to repeat the package name in the description: http://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
