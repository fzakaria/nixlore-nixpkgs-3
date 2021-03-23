From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Tue, 23 Mar 2021 01:59:26 +0000
Message-ID: <80113.rc599192523@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.abe8f500d07a@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.abe8f500d07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r599192523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6469,6 +6469,8 @@ in
>      tex = texlive.combined.scheme-small;
>    };
>  
> +  StevenBlack-hosts = callPackage ../applications/networking/StevenBlack-hosts {};

```suggestion
  stevenblack-hosts = callPackage ../applications/networking/StevenBlack-hosts { };
```
