From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serverlessrepo: init at 0.1.6
Date: Wed, 02 Jan 2019 07:20:19 +0000
Message-ID: <53095.rc244671924@nixpkgs.nixlore.dev>
In-Reply-To: <53095.patch.6707b7df700b@nixpkgs.nixlore.dev>
References: <53095@nixpkgs.nixlore.dev> <53095.patch.6707b7df700b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53095#discussion_r244671924
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "serverlessrepo";
> +  version = "0.1.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "384dc37394ffe1c8036f79a78b15bada4cb954a39f07bdf68f123c1a191fd0b2";
> +  };
> +  doCheck = false;

Why are tests disabled?
