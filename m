From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x3270: init at 4.0ga9
Date: Thu, 23 Apr 2020 16:57:28 +0000
Message-ID: <79072.rc413965143@nixpkgs.nixlore.dev>
In-Reply-To: <79072.patch.c375dc788d3c@nixpkgs.nixlore.dev>
References: <79072@nixpkgs.nixlore.dev> <79072.patch.c375dc788d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79072#discussion_r413965143
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26551,4 +26551,5 @@ in
>  
>    btcdeb = callPackage ../applications/blockchains/btcdeb {};
>  
> +  x3270 = callPackage ../applications/misc/x3270 { };

I know the current state of all-packages is in disarray, but please attempt to sort this with other entries :)
