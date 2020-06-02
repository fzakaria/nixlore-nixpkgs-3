From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Tue, 02 Jun 2020 12:08:36 +0000
Message-ID: <49054.rc433826247@nixpkgs.nixlore.dev>
In-Reply-To: <49054.patch.05335703fcfd@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev> <49054.patch.05335703fcfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#discussion_r433826247
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17273,6 +17273,8 @@ with pkgs;
>  
>    hovercraft = python3Packages.callPackage ../applications/misc/hovercraft { };
>  
> +  homely = callPackage ../applications/misc/homely {};

```suggestion
  homely = python3Packages.callPackage ../applications/misc/homely {};
```
