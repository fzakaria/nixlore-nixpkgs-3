From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Thu, 12 Apr 2018 10:20:29 +0000
Message-ID: <38783.rc181032989@nixpkgs.nixlore.dev>
In-Reply-To: <38783.patch.ea1c1c66ac8b@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev> <38783.patch.ea1c1c66ac8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#discussion_r181032989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5605,6 +5605,7 @@ in {
>    flask-restplus = callPackage ../development/python-modules/flask-restplus { };
>  
>    flask_script = callPackage ../development/python-modules/flask-script { };
> +  flask-silk = callPackage ../development/python-modules/flask-silk { };

whitespace
