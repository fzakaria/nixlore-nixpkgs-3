From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Wed, 11 Mar 2020 07:52:33 +0000
Message-ID: <74716.rc390793468@nixpkgs.nixlore.dev>
In-Reply-To: <74716.rc390480363@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev> <74716.rc390480363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r390793468
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testing-common-database/default.nix b/pkgs/development/python-modules/testing-common-database/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  # There are no unit tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "utilities for testing.* packages";
> +    homepage = https://github.com/tk0miya/testing.common.database;

Fixed.
