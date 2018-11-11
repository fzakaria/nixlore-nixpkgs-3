From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gym: init at 0.9.6
Date: Sun, 11 Nov 2018 09:00:28 +0000
Message-ID: <50221.rc232479403@nixpkgs.nixlore.dev>
In-Reply-To: <50221.patch.269b100180bb@nixpkgs.nixlore.dev>
References: <50221@nixpkgs.nixlore.dev> <50221.patch.269b100180bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50221#discussion_r232479403
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0llbhn3zdlsz2crd5grd1yygg8zp2shsclc24iqix5gw5f65clx5";
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy requests six pyglet scipy
> +  ];
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.
