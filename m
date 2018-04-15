From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-silk: init at 0.2
Date: Sun, 15 Apr 2018 10:33:20 +0000
Message-ID: <38783.rc181577825@nixpkgs.nixlore.dev>
In-Reply-To: <38783.rc181555754@nixpkgs.nixlore.dev>
References: <38783@nixpkgs.nixlore.dev> <38783.rc181555754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38783#discussion_r181577825
X-GitHub-Login: timokau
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

Ah I see.
