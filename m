From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: add basic tests
Date: Sat, 25 Apr 2020 05:55:56 +0000
Message-ID: <85976.rc414989802@nixpkgs.nixlore.dev>
In-Reply-To: <85976.rc414934413@nixpkgs.nixlore.dev>
References: <85976@nixpkgs.nixlore.dev> <85976.rc414934413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85976#discussion_r414989802
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-project/Makefile b/pkgs/build-support/setup-hooks/wrap-gapps-hook/tests/sample-project/Makefile
> @@ -0,0 +1,23 @@
> +PREFIX = $(out)

Python tests are in `pkgs/development/interpreters/python/`
