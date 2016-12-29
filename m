From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Thu, 29 Dec 2016 08:36:14 +0000
Message-ID: <21398.rc94112022@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.8269f59069a8@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.8269f59069a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r94112022
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Flask-RESTful/default.nix b/pkgs/development/python-modules/Flask-RESTful/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0hjcmdb56b7z4bkw848lxfkyrpnkwzmqn2dgnlv12mwvjpzsxr6c";
> +  };
> +  PYTHON_EGG_CACHE = "`pwd`/.egg-cache";
> +  meta = with stdenv.lib; {
> +    description = "Simple framework for creating REST APIs";
> +    homepage    = "https://github.com/flask-restful/flask-restful/";
> +    license     = licenses.bsd3;
> +    platforms   = platforms.linux;

lib.platforms.linux
