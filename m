From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: init at 4.2.0.6
Date: Tue, 19 May 2020 18:28:17 +0000
Message-ID: <86219.rc427512488@nixpkgs.nixlore.dev>
In-Reply-To: <86219.patch.26b975f77247@nixpkgs.nixlore.dev>
References: <86219@nixpkgs.nixlore.dev> <86219.patch.26b975f77247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86219#discussion_r427512488
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -669,6 +669,8 @@ in
>  
>    aptly = callPackage ../tools/misc/aptly { };
>  
> +  asf = callPackage ../applications/misc/asf { };

```suggestion
  ArchiSteamFarm = callPackage ../applications/misc/asf { };
```
Perhaps?
