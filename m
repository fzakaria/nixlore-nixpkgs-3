From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bacpypes: init at 0.18.0
Date: Sun, 29 Dec 2019 12:21:19 +0000
Message-ID: <76191.rc361846537@nixpkgs.nixlore.dev>
In-Reply-To: <76191.rc360746710@nixpkgs.nixlore.dev>
References: <76191@nixpkgs.nixlore.dev> <76191.rc360746710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76191#discussion_r361846537
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bacpypes/default.nix b/pkgs/development/python-modules/bacpypes/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +  nativeBuildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ wheel ];
> +
> +
> +  # Time test fails
> +  doCheck = false;

How can I disable them from nix?
