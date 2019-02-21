From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Thu, 21 Feb 2019 05:11:54 +0000
Message-ID: <56078.rc258781842@nixpkgs.nixlore.dev>
In-Reply-To: <56078.rc258456037@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.rc258456037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258781842
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9cc57da08896627d0f34cf6ae76bd3358a5e6e155f612137ff343dd787134720";
> +  };
> +
> +  patches = [
> +    ./marshmallow-polyfield.patch

I adopted an appropriate version of `marshmallow_polyfield` so this patch is not needed anymore.
