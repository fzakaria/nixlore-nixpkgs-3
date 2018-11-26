From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Mon, 26 Nov 2018 02:45:01 +0000
Message-ID: <50955.rc236109010@nixpkgs.nixlore.dev>
In-Reply-To: <50955.rc235976113@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev> <50955.rc235976113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#discussion_r236109010
X-GitHub-Login: costrouc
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

Fixed
