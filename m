From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ecos: init at 2.0.7.post1
Date: Tue, 04 Feb 2020 04:11:45 +0000
Message-ID: <78882.rc374466224@nixpkgs.nixlore.dev>
In-Reply-To: <78882.rc373121608@nixpkgs.nixlore.dev>
References: <78882@nixpkgs.nixlore.dev> <78882.rc373121608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78882#discussion_r374466224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, scipy
> +  # check inputs
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ecos";
> +  version = "2.0.7.post1";

... the correct thing would have been to do so a 2.0.8. That's what patch releases are for... but ok.
