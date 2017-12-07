From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move pluggy to separate module
Date: Thu, 07 Dec 2017 13:16:07 +0000
Message-ID: <32392.rc155516863@nixpkgs.nixlore.dev>
In-Reply-To: <32392.patch.cfdc653cc69a@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev> <32392.patch.cfdc653cc69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392#discussion_r155516863
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -344,6 +346,8 @@ in {
>  
>    rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
>  
> +  salmon = callPackage ../development/python-modules/salmon { };

What's up with this reference?
