From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Thu, 17 Oct 2019 05:46:20 +0000
Message-ID: <71244.rc335818253@nixpkgs.nixlore.dev>
In-Reply-To: <71244.rc335765439@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev> <71244.rc335765439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#discussion_r335818253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0d8c636zhswxd91ldlmdxxlyym2fj3bk1iqmpc1jp3hg7vvc7w03";
> +  };
> +
> +  # According to their docs, this library is for Python 3+.
> +  disabled = isPy27;
> +
> +  propagatedBuildInputs = [ cookiecutter networkx pandas tornado tqdm ];
> +

do you mind pasting the results?
