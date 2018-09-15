From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doitlive: 3.0.3 -> 4.0.1
Date: Sat, 15 Sep 2018 21:18:06 +0000
Message-ID: <46668.rc217895705@nixpkgs.nixlore.dev>
In-Reply-To: <46668.patch.ff2dddac7d9e@nixpkgs.nixlore.dev>
References: <46668@nixpkgs.nixlore.dev> <46668.patch.ff2dddac7d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46668#discussion_r217895705
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -554,6 +554,8 @@ in {
>  
>    serversyncstorage = callPackage ../development/python-modules/serversyncstorage {};
>  
> +  shellingham = callPackage ../development/python-modules/shellingham {};

Can you put those into individual commits?
