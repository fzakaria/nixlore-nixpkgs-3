From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial_4: init at 4.9.1
Date: Sat, 04 Jan 2020 15:21:56 +0000
Message-ID: <76903.rc363040456@nixpkgs.nixlore.dev>
In-Reply-To: <76903.patch.0e12a91647ee@nixpkgs.nixlore.dev>
References: <76903@nixpkgs.nixlore.dev> <76903.patch.0e12a91647ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76903#discussion_r363040456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20049,6 +20049,9 @@ in
>  
>    menumaker = callPackage ../applications/misc/menumaker { };
>  
> +  mercurial4_9 = callPackage ../applications/version-management/mercurial/4.9.nix {

`mercurial_4`
