From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.robotframework-databaselibrary: init at 1.2.4
Date: Fri, 23 Aug 2019 23:29:56 +0000
Message-ID: <67339.rc317330261@nixpkgs.nixlore.dev>
In-Reply-To: <67339.patch.dc95f379f56f@nixpkgs.nixlore.dev>
References: <67339@nixpkgs.nixlore.dev> <67339.patch.dc95f379f56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67339#discussion_r317330261
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # unit tests are impure
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ robotframework ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Database Library contains utilities meant for Robot Framework";

Do you mind adding yourself as a maintainer?
