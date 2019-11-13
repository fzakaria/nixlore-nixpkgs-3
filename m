From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:05:23 +0000
Message-ID: <73074.rc346000920@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.3fb612cdc92c@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.3fb612cdc92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346000920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mongoengine/default.nix b/pkgs/development/python-modules/mongoengine/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # tests require mongodb running in background
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "MongoEngine is a Python Object-Document Mapper for working with MongoDB";
> +    homepage = http://mongoengine.org/;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.costrouc ];

should probably remove costrouc as a maintainer
