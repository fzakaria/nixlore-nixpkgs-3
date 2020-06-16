From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Tue, 16 Jun 2020 19:04:12 +0000
Message-ID: <88698.rc441078379@nixpkgs.nixlore.dev>
In-Reply-To: <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.patch.008a3358f8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r441078379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7416,6 +7416,8 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  maestral = callPackage ../development/python-modules/maestral { };
> +

please attempt to sort this, I know the condition of the file isn't amazing
