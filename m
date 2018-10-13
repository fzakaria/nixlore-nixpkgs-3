From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eradicate: init at 0.2.1
Date: Sat, 13 Oct 2018 10:51:27 +0000
Message-ID: <47894.rc224956706@nixpkgs.nixlore.dev>
In-Reply-To: <47894.rc224724831@nixpkgs.nixlore.dev>
References: <47894@nixpkgs.nixlore.dev> <47894.rc224724831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47894#discussion_r224956706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eradicate/default.nix b/pkgs/development/python-modules/eradicate/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "092zmck919bn6sl31ixrzhn88g9nvhwzmwzpq8dzgn6c8k2h3bzr";
> +  };
> +
> +  meta = with lib; {
> +    description = "eradicate removes commented-out code from Python files.";

Good one, I missed it.
