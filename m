From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 20:13:09 +0000
Message-ID: <29305.rc138726214@nixpkgs.nixlore.dev>
In-Reply-To: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138726214
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11176,6 +11176,10 @@ in {
>  
>    keyring = callPackage ../development/python-modules/keyring { };
>  
> +  kivy = callPackage ../development/python-modules/kivy { inherit stdenv buildPythonPackage fetchPypi maintainers platforms licenses pkgs self ; };

callPackage will populate the arguments automatically
