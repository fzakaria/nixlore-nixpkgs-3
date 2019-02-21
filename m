From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: split into versions (major releases)
Date: Thu, 21 Feb 2019 23:23:04 +0000
Message-ID: <56159.rc259158364@nixpkgs.nixlore.dev>
In-Reply-To: <56159.patch.e15254613dbf@nixpkgs.nixlore.dev>
References: <56159@nixpkgs.nixlore.dev> <56159.patch.e15254613dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56159#discussion_r259158364
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -943,7 +943,9 @@ in
>  
>    bluemix-cli = callPackage ../tools/admin/bluemix-cli { };
>  
> -  charles = callPackage ../applications/networking/charles { };
> +  charles = callPackage ../applications/networking/charles/charles-4.x.nix { };

```suggestion
  charles = charles4;
```
