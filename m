From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:23:29 +0000
Message-ID: <44459.rc207711341@nixpkgs.nixlore.dev>
In-Reply-To: <44459.patch.74732ec29895@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev> <44459.patch.74732ec29895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#discussion_r207711341
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1579,6 +1579,10 @@ with pkgs;
>  
>    asynk = callPackage ../tools/networking/asynk { };
>  
> +  b2sum = callPackage ../tools/security/b2sum {

We should probably move [tthsum](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/tthsum/default.nix) from ../tools/misc to ../tools/security then, for conformance.
