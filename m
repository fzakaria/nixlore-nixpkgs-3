From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.textacy: init at 0.4.1
Date: Thu, 14 Sep 2017 07:35:35 +0000
Message-ID: <29334.rc138817193@nixpkgs.nixlore.dev>
In-Reply-To: <29334.patch.3b1877f4c0e0@nixpkgs.nixlore.dev>
References: <29334@nixpkgs.nixlore.dev> <29334.patch.3b1877f4c0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29334#discussion_r138817193
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, ftfy
> +, pyemd
> +, six
> +, cffi
> +, nose
> +}:
> +let
> +  ijson = buildPythonPackage rec {

why are these packages not called from `python-packages.nix`?
