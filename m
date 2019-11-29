From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflr5: init at 6.47
Date: Fri, 29 Nov 2019 17:59:46 +0000
Message-ID: <70487.rc352218276@nixpkgs.nixlore.dev>
In-Reply-To: <70487.patch.d5dc2cc7ba0b@nixpkgs.nixlore.dev>
References: <70487@nixpkgs.nixlore.dev> <70487.patch.d5dc2cc7ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70487#discussion_r352218276
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23739,6 +23739,8 @@ in
>  
>    thepeg = callPackage ../development/libraries/physics/thepeg { };
>  
> +  xflr5 = libsForQt5.callPackage ../applications/science/physics/xflr5 { };

@esclear there is a section `### PHYSICS` with other "interactive" apps.
Look for sherpa or xfitter for example.
