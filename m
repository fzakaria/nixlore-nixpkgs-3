From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Mon, 05 Nov 2018 08:57:07 +0000
Message-ID: <49764.rc230670528@nixpkgs.nixlore.dev>
In-Reply-To: <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev> <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#discussion_r230670528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -4,13 +4,12 @@
>  , ansible
>  , pytest
>  , mock
> -, isPy3k
> +, python3Packages

Please never do this for packages called from `python-packages.nix`!
Where is this package even used?
