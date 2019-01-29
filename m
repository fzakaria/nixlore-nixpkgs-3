From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pythonparser: init at 1.3
Date: Tue, 29 Jan 2019 21:01:45 +0000
Message-ID: <54231.rc252015655@nixpkgs.nixlore.dev>
In-Reply-To: <54231.rc251889676@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev> <54231.rc251889676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231#discussion_r252015655
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, regex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pythonparser";
> +  version = "1.3";
> +
> +  disabled = pythonAtLeast "3.7";

Good find. Asking for clarification.
