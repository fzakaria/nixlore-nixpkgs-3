From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: 4.16 -> 4.16.1
Date: Fri, 08 Feb 2019 08:14:30 +0000
Message-ID: <55306.rc254983838@nixpkgs.nixlore.dev>
In-Reply-To: <55306.patch.69e64aa3ba11@nixpkgs.nixlore.dev>
References: <55306@nixpkgs.nixlore.dev> <55306.patch.69e64aa3ba11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55306#discussion_r254983838
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/gaps.nix b/pkgs/applications/window-managers/i3/gaps.nix
> @@ -3,12 +3,12 @@
>  i3.overrideAttrs (oldAttrs : rec {
>  
>    name = "i3-gaps-${version}";
> -  version = "4.16";
> +  version = "4.16.1";
>    releaseDate = "2018-03-13";

```suggestion
   releaseDate = "2019-01-27";
```
