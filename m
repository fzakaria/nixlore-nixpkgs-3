From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Thu, 12 Apr 2018 10:30:10 +0000
Message-ID: <38783.rc181035236@nixpkgs.nixlore.dev>
In-Reply-To: <38783.patch.ea1c1c66ac8b@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev> <38783.patch.ea1c1c66ac8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#discussion_r181035236
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-silk/default.nix b/pkgs/development/python-modules/flask-silk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Adds silk icons to your Flask application or module, or extension.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
