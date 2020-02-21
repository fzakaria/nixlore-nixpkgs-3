From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.scikits-odes: 2.4.0-9-g93075ae -> 2.6.1
Date: Fri, 21 Feb 2020 23:29:35 +0000
Message-ID: <80540.rc382852899@nixpkgs.nixlore.dev>
In-Reply-To: <80540.rc381394359@nixpkgs.nixlore.dev>
References: <80540@nixpkgs.nixlore.dev> <80540.rc381394359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80540#discussion_r382852899
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14398,8 +14398,6 @@ in
>  
>    sundials = callPackage ../development/libraries/sundials { };

It's unrelated to the package bump - I'd rather see that in a separate commit in #79864.
