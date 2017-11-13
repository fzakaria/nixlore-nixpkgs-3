From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Mon, 13 Nov 2017 17:01:54 +0000
Message-ID: <30552.rc150601600@nixpkgs.nixlore.dev>
In-Reply-To: <30552.patch.1327d0979344@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.patch.1327d0979344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r150601600
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpyq/default.nix b/pkgs/development/python-modules/mpyq/default.nix
> @@ -0,0 +1,23 @@
> +{ buildPythonPackage
> +, lib
> +, fetchPypi
> +, argparse

unused
