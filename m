From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.pycassa: init at 1.11.2
Date: Wed, 15 Mar 2017 13:59:24 +0000
Message-ID: <23920.rc106171017@nixpkgs.nixlore.dev>
In-Reply-To: <23920.patch.4f12c107c19f@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev> <23920.patch.4f12c107c19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920#discussion_r106171017
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19676,6 +19676,23 @@ in {
>      };
>    };
>  
> +  pycassa = buildPythonPackage rec {

please move this to `pkgs/development/python-modules/pycassa/default.nix`
