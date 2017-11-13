From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 13 Nov 2017 17:01:49 +0000
Message-ID: <30552.rc150601581@nixpkgs.nixlore.dev>
In-Reply-To: <30552.patch.08508f531932@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.patch.08508f531932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r150601581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/absl-py/default.nix b/pkgs/development/python-modules/absl-py/default.nix
> @@ -0,0 +1,29 @@
> +{ buildPythonPackage
> +, lib
> +, fetchPypi
> +, six
> +, pytest

unused
