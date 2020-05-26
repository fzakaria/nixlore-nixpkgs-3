From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ergo: init at 3.2.5
Date: Tue, 26 May 2020 19:18:24 +0000
Message-ID: <88881.rc430648746@nixpkgs.nixlore.dev>
In-Reply-To: <88881.patch.e04964d52822@nixpkgs.nixlore.dev>
References: <88881@nixpkgs.nixlore.dev> <88881.patch.e04964d52822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88881#discussion_r430648746
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23206,6 +23206,8 @@ in
>    dogecoin  = callPackage ../applications/blockchains/dogecoin.nix { boost = boost165; withGui = true; };
>    dogecoind = callPackage ../applications/blockchains/dogecoin.nix { boost = boost165; withGui = false; };
>  
> +  ergo = callPackage ../applications/blockchains/ergo { };
> +

```suggestion

```
