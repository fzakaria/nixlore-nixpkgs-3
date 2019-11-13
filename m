From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:03:14 +0000
Message-ID: <73074.rc345999984@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.9c983fbf04ce@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.9c983fbf04ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345999984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # tests require working mongodb connection
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Flask-MongoEngine is a Flask extension that provides integration with MongoEngine and WTF model forms";
> +    homepage = https://github.com/mongoengine/flask-mongoengine;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.costrouc ];

I would remove costrouc as a maintainer, unless he has your permission to do so. But I would l ike to see you add yourself :)
