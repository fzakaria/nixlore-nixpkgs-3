From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.4.1 -> 2.4.3
Date: Mon, 01 Jul 2019 03:37:22 +0000
Message-ID: <63939.rc298872687@nixpkgs.nixlore.dev>
In-Reply-To: <63939.patch.c507dfc231e9@nixpkgs.nixlore.dev>
References: <63939@nixpkgs.nixlore.dev> <63939.patch.c507dfc231e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63939#discussion_r298872687
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -31,13 +31,13 @@ with stdenv.lib;
> [...]
>    name = "keepassxc-${version}";
> -  version = "2.4.1";
> +  version = "2.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "keepassxreboot";
>      repo = "keepassxc";
>      rev = "${version}";

```suggestion
    rev = version;
```
