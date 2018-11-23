From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Fri, 23 Nov 2018 15:42:49 +0000
Message-ID: <50955.rc235976113@nixpkgs.nixlore.dev>
In-Reply-To: <50955.patch.3a9277e5c16d@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev> <50955.patch.3a9277e5c16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#discussion_r235976113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlite-web/default.nix b/pkgs/development/tools/database/sqlite-web/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = with pythonPackages; [ flask peewee pygments ];
> +
> +  # no tests in repository
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Web-based SQLite database browser.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
