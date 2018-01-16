From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.nimfa: init at 1.3.1
Date: Tue, 16 Jan 2018 10:38:27 +0000
Message-ID: <33918.rc161718187@nixpkgs.nixlore.dev>
In-Reply-To: <33918.patch.4c9901121450@nixpkgs.nixlore.dev>
References: <33918@nixpkgs.nixlore.dev> <33918.patch.4c9901121450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33918#discussion_r161718187
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "05d0m5n96bg6wj94r7m1har48f93797gk5v9s62zdv7x83a6n6j5";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy ];
> +  buildInputs = [ matplotlib pytest ];
> +  doCheck = false; # errors

What kind of errors? Are these upstream issues? If so, did you report them?
