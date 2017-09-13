From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python-kivy: init at 1.10.0
Date: Wed, 13 Sep 2017 20:12:33 +0000
Message-ID: <29305.rc138726064@nixpkgs.nixlore.dev>
In-Reply-To: <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
References: <29305@nixpkgs.nixlore.dev> <29305.patch.fa37afb6e908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29305#discussion_r138726064
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/kivy-garden.nix b/pkgs/development/python-modules/kivy/kivy-garden.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    description = "The kivy garden installation script, split into its own package for convenient use in buildozer.";
> +
> +    homepage    = "https://pypi.python.org/pypi/kivy-garden";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ vanschelven ];
> +    platforms   = platforms.unix;  # Can only test linux; in principle other platforms are supported

`buildPythonPackage` already sets platforms
