From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 18:51:14 +0000
Message-ID: <51179.rc237613832@nixpkgs.nixlore.dev>
In-Reply-To: <51179.rc237584052@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.rc237584052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r237613832
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1l845lh6gr5mpwcif8qcxksvira7ksr9cipcz5wpk7ll5s4x6z8v";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/mahmoud/boltons;
> +    description = "Functionality that should be in the standard library";

 Where's that coming from? I usually try to use (some subset of) the description from PyPI.
