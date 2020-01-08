From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflr5: init at 6.47
Date: Wed, 08 Jan 2020 22:53:37 +0000
Message-ID: <70487.rc364483893@nixpkgs.nixlore.dev>
In-Reply-To: <70487.rc352218276@nixpkgs.nixlore.dev>
References: <70487@nixpkgs.nixlore.dev> <70487.rc352218276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70487#discussion_r364483893
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23739,6 +23739,8 @@ in
>  
>    thepeg = callPackage ../development/libraries/physics/thepeg { };
>  
> +  xflr5 = libsForQt5.callPackage ../applications/science/physics/xflr5 { };

Okay, moved it.
