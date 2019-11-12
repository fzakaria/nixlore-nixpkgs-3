From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.authlib: init at 0.13
Date: Tue, 12 Nov 2019 17:23:10 +0000
Message-ID: <73290.rc345339810@nixpkgs.nixlore.dev>
In-Reply-To: <73290.patch.ed691f99bdb9@nixpkgs.nixlore.dev>
References: <73290@nixpkgs.nixlore.dev> <73290.patch.ed691f99bdb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73290#discussion_r345339810
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    pname = "Authlib";
> +    sha256 = "0280wizg0q721dg95d55il5dlmmdw4y28c5gg4dmb9kr8cc4l6j0";
> +  };
> +
> +  propagatedBuildInputs = [ cryptography requests ];
> +
> +  # no tests included
> +  doCheck = false;

since they have a github and do releases on it, do you mind checking out from github?

tests are really important in python to ensure that our disregard for versioning doesn't break anything
