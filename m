From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Tue, 27 Apr 2021 01:21:25 +0000
Message-ID: <87054.rc620766696@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.7e77a54d14f3@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.7e77a54d14f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r620766696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25953,6 +25953,10 @@ in
>  
>    terragrunt = callPackage ../applications/networking/cluster/terragrunt {};
>  
> +  inherit (callPackage ../applications/misc/themix {})
> +  themix-gui
> +  themixPlugins;

```suggestion
    themix-gui
    themixPlugins;
```
