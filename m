From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Fri, 06 Dec 2019 16:25:27 +0000
Message-ID: <75106.rc354916607@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.8f5fe9637ac8@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.8f5fe9637ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r354916607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, joblib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sacremoses";
> +  version = "0.0.35";
> +
> +  src = fetchgit {

please use fetchFromGitHub
