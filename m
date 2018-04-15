From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Sun, 15 Apr 2018 10:10:42 +0000
Message-ID: <38783.rc181577242@nixpkgs.nixlore.dev>
In-Reply-To: <38783.rc181555754@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev> <38783.rc181555754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#discussion_r181577242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-silk/default.nix b/pkgs/development/python-modules/flask-silk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    flask
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Adds silk icons to your Flask application or module, or extension";
> +    license = licenses.bsd2;

In
https://github.com/NixOS/nixpkgs/blob/92f0d31b949bcf018262252408b8a69376a6cb68/lib/licenses.nix#L92-L95
you can see that `bsd3` stands for the 3-clause version. Flask-silk's license is a variant of the 3-clause version.
