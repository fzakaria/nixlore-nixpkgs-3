From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Tue, 10 Mar 2020 17:18:56 +0000
Message-ID: <74716.rc390480363@nixpkgs.nixlore.dev>
In-Reply-To: <74716.patch.11da668a9fe5@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev> <74716.patch.11da668a9fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r390480363
X-GitHub-Login: jonringer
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

```suggestion
    homepage = "https://github.com/tk0miya/testing.common.database";
```
