From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:43:20 +0000
Message-ID: <44459.rc207711908@nixpkgs.nixlore.dev>
In-Reply-To: <44459.rc207711341@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev> <44459.rc207711341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#discussion_r207711908
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1579,6 +1579,10 @@ with pkgs;
>  
>    asynk = callPackage ../tools/networking/asynk { };
>  
> +  b2sum = callPackage ../tools/security/b2sum {

I judged by `tthsum` and `rhash` and decided the latter was placed more appropriately, so, yes, I think, we should.
