From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sun, 17 Dec 2017 19:02:48 +0000
Message-ID: <32760.rc157376718@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.1192fd7c776a@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.1192fd7c776a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r157376718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6252,6 +6254,10 @@ in {
>  
>    paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
>  
> +  papis = callPackage ../applications/office/papis { };

This is not correct. If its a Python library then it should be called from here but the expression should be in `pkgs/development/python-modules`
