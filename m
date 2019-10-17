From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Thu, 17 Oct 2019 00:31:38 +0000
Message-ID: <71028.rc335766424@nixpkgs.nixlore.dev>
In-Reply-To: <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r335766424
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/managesieve/default.nix b/pkgs/development/python-modules/managesieve/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, pytestrunner
> +, pytest
> +}:
> +
> +with stdenv.lib;

unused
```suggestion
```
