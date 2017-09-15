From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.textacy: init at 0.4.1
Date: Fri, 15 Sep 2017 05:45:35 +0000
Message-ID: <29334.rc139068107@nixpkgs.nixlore.dev>
In-Reply-To: <29334.rc138818027@nixpkgs.nixlore.dev>
References: <29334@nixpkgs.nixlore.dev> <29334.rc138818027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29334#discussion_r139068107
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27308,6 +27322,12 @@ EOF
>  
>    spacy = callPackage ../development/python-modules/spacy { };
>  
> +  spacy_models = callPackage ../development/python-modules/spacy/models.nix { };

I think I will pass on this because the data model packages have dependencies on spacy.
