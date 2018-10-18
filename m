From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Thu, 18 Oct 2018 21:11:49 +0000
Message-ID: <48674.rc226467200@nixpkgs.nixlore.dev>
In-Reply-To: <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226467200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21195,6 +21195,8 @@ with pkgs;
>  
>    ### PHYSICS
>  
> +  mcfm = callPackage ../applications/science/physics/MCFM { stdenv = gccStdenv; };

Could you add a comment explaining why this is needed and possibly report upstream that it fails with clang and link the thread here?
