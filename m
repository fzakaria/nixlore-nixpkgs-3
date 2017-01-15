From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tryton: init 4.2.1
Date: Sun, 15 Jan 2017 00:24:46 +0000
Message-ID: <21899.rc96127394@nixpkgs.nixlore.dev>
In-Reply-To: <21899.patch.37788f13b728@nixpkgs.nixlore.dev>
References: <21899@nixpkgs.nixlore.dev> <21899.patch.37788f13b728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21899#discussion_r96127394
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,6 +4066,8 @@ in
>  
>    trousers = callPackage ../tools/security/trousers { };
>  
> +  tryton = pythonPackages.tryton;

As this is not a library, please put it into a separate directory instead of `pythonPackages`
