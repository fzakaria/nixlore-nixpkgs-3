From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py-radix: init at v0.10.0
Date: Tue, 16 Apr 2019 09:54:43 +0000
Message-ID: <58145.rc275720060@nixpkgs.nixlore.dev>
In-Reply-To: <58145.patch.5bfe5070ee20@nixpkgs.nixlore.dev>
References: <58145@nixpkgs.nixlore.dev> <58145.patch.5bfe5070ee20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58145#discussion_r275720060
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-radix/default.nix b/pkgs/development/python-modules/py-radix/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mjschultz";
> +    repo = "py-radix";
> +    rev = version;
> +    sha256 = "01xyn9lg6laavnzczf5bck1l1c2718ihxx0hvdkclnnxjqhbrqis";
> +  };
> +
> +  doCheck = true;

this is the default, so remove
