From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Tue, 13 Aug 2019 07:40:47 +0000
Message-ID: <65775.rc313257466@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.05f549e857a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r313257466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -0,0 +1,30 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, pytest_3

I just merged a changeset removing `pytest_3`. If it's not possible to use the latest `pytest` we have, I suggest just disabling the tests.
