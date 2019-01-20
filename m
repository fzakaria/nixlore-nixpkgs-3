From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_reversion: disable checks
Date: Sun, 20 Jan 2019 17:23:42 +0000
Message-ID: <54379.rc249288066@nixpkgs.nixlore.dev>
In-Reply-To: <54379.patch.2cfcabd6b837@nixpkgs.nixlore.dev>
References: <54379@nixpkgs.nixlore.dev> <54379.patch.2cfcabd6b837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54379#discussion_r249288066
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_reversion/default.nix b/pkgs/development/python-modules/django_reversion/default.nix
> @@ -13,6 +13,7 @@ buildPythonPackage rec {
>      sha256 = "9b8a245917e1bae131d3210c9ca7efbc066e60f32efa436e391c9803c3f4b61b";
>    };
>  
> +  doCheck = false;

add comment with explanation
