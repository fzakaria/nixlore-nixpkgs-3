From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-katex: init at 0.5.1
Date: Wed, 27 Nov 2019 18:39:16 +0000
Message-ID: <74345.rc351444469@nixpkgs.nixlore.dev>
In-Reply-To: <74345.patch.29edca679197@nixpkgs.nixlore.dev>
References: <74345@nixpkgs.nixlore.dev> <74345.patch.29edca679197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74345#discussion_r351444469
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-katex/default.nix b/pkgs/development/python-modules/sphinxcontrib-katex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  # There are no unit tests
> +  doCheck = false;
> +
> +  meta = {

personal preference
```suggestion
  meta = with lib; {
```
