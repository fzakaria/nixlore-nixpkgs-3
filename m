From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 5.2.4 -> 5.3.1, bump llvm version used from 3.8 to 7
Date: Sat, 02 Feb 2019 15:10:49 +0000
Message-ID: <55015.rc253268362@nixpkgs.nixlore.dev>
In-Reply-To: <55015.rc253260503@nixpkgs.nixlore.dev>
References: <55015@nixpkgs.nixlore.dev> <55015.rc253260503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55015#discussion_r253268362
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17857,7 +17857,7 @@ in
>    kdevelop-pg-qt = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop-pg-qt.nix {};
>  
>    kdevelop = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop.nix {
> -    llvmPackages = llvmPackages_38;
> +    llvmPackages = llvmPackages_7;

Alright. Do you think this PR needs more testing? I don't use kdevelop personally.
